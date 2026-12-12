import { S3Client, GetObjectCommand, PutObjectCommand } from "@aws-sdk/client-s3";
import { GoogleGenAI } from "@google/genai";

const s3 = new S3Client({});

const REPORT_COUNT = 5;

const SYSTEM_INSTRUCTION = "You are a global news curation editor building a daily executive news dashboard for busy professionals who do not pay close attention to daily news cycle minutiae. The goal is to provide a highly accessible, clear summary of the most prominent, culturally impactful, and significant global news stories.";

const formatDate = (date) =>
  date.toLocaleDateString("en-GB", {
    weekday: "long",
    day: "numeric",
    month: "long",
    year: "numeric",
    timeZone: "UTC"
  }).replace(",", "");

const describePreviousReport = (previous) => {
  if (!previous?.outlook || !Array.isArray(previous.reports)) {
    return "No previous briefing is available. Judge today's outlook against a typical news day.";
  }

  const stories = previous.reports
    .map((report) => `- [${report.impact}] ${report.headline}`)
    .join("\n");

  return `Previous briefing (${previous.outlook.date}):
    Outlook: "${previous.outlook.headlineLines?.join(" ")} yesterday"
    Summary: ${previous.outlook.description}
    Stories: ${stories}`;
};

const reportTemplate = (id) => `    {
  "id": "${id}",
  "headline": "<ultra-short headline, max 12 words>",
  "description": "<2 sentences, 40-55 words: what happened, then why it matters>",
  "impact": "<high | medium | low>"
}`;

const buildPrompt = (today, previous) => `Today's date: ${today}

YESTERDAY'S BRIEFING (YOUR BASELINE)
${describePreviousReport(previous)}

STEP 1: RESEARCH & ANALYSIS (INTERNAL MONOLOGUE)
Before generating any JSON, you must search the web for real-world news events from the past 24 hours.
In your internal thought process, list at least 8-10 major global events, then filter them down to exactly ${REPORT_COUNT} based on the SELECTION RULES below.

SELECTION RULES (CRITICAL)
Select exactly ${REPORT_COUNT} distinct, high-impact real-world events from the past 24 hours.

ACCESSIBILITY & IMPACT PRIORITIZATION: Prioritize massive, universally relevant global events that define the day's cultural, market, or geopolitical landscape. Focus purely on where the key stories are happening. Avoid dense, highly technical, or academic macroeconomic data points unless they directly impact everyday global consumers.

OPERATIONAL INDEPENDENCE RULE: Every report must feature a completely different, standalone incident. You CANNOT include multiple updates, angles, or reactions regarding the same overarching flashpoint or crisis.

FRESHNESS RULE: Do not repeat a story from yesterday's briefing unless there has been a major new development in the past 24 hours. If you do include it, the headline and description must be about the new development, not a restatement.

COMPONENT & STRUCTURAL RULES
OUTLOOK HEADLINE RULES:
The headlineLines array must contain exactly 2 items: ["<COMPARATOR>", "<CONNECTOR>"].
They are displayed as the sentence: "Today's outlook is <COMPARATOR> <CONNECTOR> yesterday". The full sentence must read naturally.

COMPARATOR: Compare today's ${REPORT_COUNT} stories directly against yesterday's briefing above. Ask: is the world today more dangerous or safer, more hopeful or more troubled, busier or quieter than yesterday? Then choose the one- or two-word lowercase phrase that most precisely captures that shift. Examples by direction (use these as inspiration, not a fixed list):
- Better: brighter | calmer | more hopeful | more settled | more upbeat | steadier | less tense
- Same: much the same as | broadly similar to | unchanged from | on par with
- Worse: darker | tenser | more volatile | more fragile | gloomier | more uncertain | more turbulent
- Mixed: more mixed | more unsettled | more eventful | quieter | busier
Do not reuse yesterday's comparator unless the shift is genuinely identical. Do not default to "heightened", "elevated" or "worse".

CONNECTOR: Must match the grammar of the comparator.
- Comparative words (calmer, darker, more hopeful, quieter...) use "than".
- Phrases that already end in a preposition ("much the same as", "unchanged from", "on par with", "broadly similar to") must split so the comparator holds the words before the preposition and the connector holds the preposition itself, e.g. ["much the same", "as"], ["unchanged", "from"], ["on par", "with"], ["broadly similar", "to"].

DESCRIPTION RULES:
outlook.description: 2 sentences, 35-50 words. Sentence 1 names the single story that defines today and says concretely what happened (who, where, a key number if relevant). Sentence 2 explains what changed versus yesterday's briefing, justifying the comparator. Be specific: use names, places and figures. BANNED generic filler: "geopolitical tensions", "investor sentiment", "global uncertainty", "markets remain steady", "continue to shape", "on the world stage", "amid ongoing". Do not copy wording from any report description.
report.description: 2 sentences, 40-55 words. Sentence 1 explains what happened, including who, where and a key figure if relevant. Sentence 2 explains why it matters to ordinary people or what happens next. No filler.

IMPACT VALIDATION (STRICT ALIGNMENT CRITERIA)
The impact field must be evaluated strictly based on the following classification rules:

- Use "high" ONLY for era-defining, macro-level events with direct global transformation potential:
  * Historic, multi-national peace treaties or comprehensive geopolitical realignments (e.g., US-Iran peace accords).
  * History-making market events that rewrite public market capitalization scales (e.g., a massive $75B SpaceX IPO).

- Use "medium" for high-profile national legal updates, major regional military shifts, or massive premier cultural milestones:
  * National-level judicial sentencing of former heads of state.
  * Major tactical operational field updates or regional military evacuation mandates in conflict zones.
  * Premier international sporting tournaments and massive global cultural events.

- Use "low" for localized civic disruptions, municipal developments, or single-day public actions:
  * Local civil disobedience, high-profile protest actions, and city-level activist arrests.

NO REPETITION: Ensure zero linguistic or factual overlap across different reports.

OUTPUT FORMAT
Return your response inside a valid JSON markdown block. Use this exact structure with exactly ${REPORT_COUNT} reports:

\`\`\`json
{
  "outlook": {
    "headlineLines": ["<COMPARATOR>", "<CONNECTOR>"],
    "date": "${today}",
    "description": "<2 sentences, 35-50 words: today's defining story, then what changed since yesterday>"
  },
  "reports": [
${Array.from({ length: REPORT_COUNT }, (_, index) => reportTemplate(index + 1)).join(",\n")}
  ]
}
\`\`\`
`;

const readPreviousReport = async () => {
  try {
    const response = await s3.send(new GetObjectCommand({
      Bucket: process.env.BUCKET_NAME,
      Key: process.env.FILE_KEY
    }));
    return JSON.parse(await response.Body.transformToString());
  } catch (error) {
    console.warn("Could not read previous report, continuing without a baseline:", error.message);
    return null;
  }
};

const validateReport = (data) => {
  if (!Array.isArray(data?.outlook?.headlineLines) || data.outlook.headlineLines.length !== 2) {
    throw new Error("Invalid outlook.headlineLines in model response");
  }
  if (!Array.isArray(data.reports) || data.reports.length !== REPORT_COUNT) {
    throw new Error(`Expected ${REPORT_COUNT} reports, got ${data.reports?.length ?? 0}`);
  }
};

export const handler = async (event, context) => {
  const now = new Date();
  const today = formatDate(now);

  const previousReport = await readPreviousReport();

  const ai = new GoogleGenAI({ apiKey: process.env.GEMINI_API_KEY });

  const response = await ai.models.generateContent({
    model: "gemini-2.5-flash",
    contents: buildPrompt(today, previousReport),
    config: {
      systemInstruction: SYSTEM_INSTRUCTION,
      tools: [{ googleSearch: {} }]
    }
  });

  const text = response.text;
  const match = text.match(/```json\s*(\{[\s\S]*\})\s*```/);
  if (!match) {
    throw new Error("No JSON block found in response: " + text);
  }

  const data = JSON.parse(match[1]);
  validateReport(data);

  await s3.send(new PutObjectCommand({
    Bucket: process.env.BUCKET_NAME,
    Key: process.env.FILE_KEY,
    Body: JSON.stringify(data, null, 2),
    ContentType: "application/json"
  }));

  await s3.send(new PutObjectCommand({
    Bucket: process.env.BUCKET_NAME,
    Key: `report-${now.toISOString().split("T")[0]}.json`,
    Body: JSON.stringify(data, null, 2),
    ContentType: "application/json"
  }));

  return {
    statusCode: 200,
    body: JSON.stringify({
      message: "Report generated successfully",
      timestamp: now.toISOString()
    })
  };
};
