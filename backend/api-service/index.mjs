import { S3Client, GetObjectCommand, NoSuchKey } from "@aws-sdk/client-s3";

// Initialised once per container — reused across warm Lambda invocations
const s3 = new S3Client({
  maxAttempts: 3, // built-in exponential backoff retry
});

// ── Environment ──────────────────────────────────────────────────────────────

const getEnvVar = (name) => {
  const value = process.env[name];
  if (!value) throw new Error(`Missing required environment variable: ${name}`);
  return value;
};

// Validate env at cold-start so misconfiguration surfaces immediately,
// not mid-request. Will cause the Lambda to fail fast on deploy.
const CONFIG = {
  bucket: getEnvVar("BUCKET_NAME"),
  key: getEnvVar("FILE_KEY"),
};

// ── S3 ───────────────────────────────────────────────────────────────────────

const fetchJsonFromS3 = async (bucket, key) => {
  const command = new GetObjectCommand({ Bucket: bucket, Key: key });
  const response = await s3.send(command);
  const bodyString = await response.Body.transformToString("utf-8");
  return JSON.parse(bodyString);
};

// ── Response helpers ─────────────────────────────────────────────────────────

const GENERIC_ERROR_MESSAGE = "An unexpected error occurred. Please try again later.";

const jsonResponse = (statusCode, body) => ({
  statusCode,
  headers: {
    "Content-Type": "application/json",
    "Cache-Control": "no-store",
  },
  body: JSON.stringify(body),
});

// ── Handler ──────────────────────────────────────────────────────────────────

export const handler = async (_event, context) => {
  const requestId = context?.awsRequestId ?? "unknown";
  const log = (level, message, meta = {}) =>
    console[level](JSON.stringify({ requestId, level, message, ...meta }));

  try {
    const data = await fetchJsonFromS3(CONFIG.bucket, CONFIG.key);

    log("info", "S3 fetch succeeded", { bucket: CONFIG.bucket, key: CONFIG.key });

    return jsonResponse(200, data);
  } catch (error) {
    if (error instanceof NoSuchKey) {
      log("warn", "S3 key not found", { bucket: CONFIG.bucket, key: CONFIG.key });
      return jsonResponse(404, { message: "The requested resource could not be found." });
    }

    if (error instanceof SyntaxError) {
      log("error", "S3 object contains malformed JSON", {
        bucket: CONFIG.bucket,
        key: CONFIG.key,
        error: error.message,
      });
      return jsonResponse(502, { message: GENERIC_ERROR_MESSAGE });
    }

    log("error", "Unhandled error fetching from S3", {
      name: error.name,
      error: error.message,
      stack: error.stack,
    });

    return jsonResponse(500, { message: GENERIC_ERROR_MESSAGE });
  }
};