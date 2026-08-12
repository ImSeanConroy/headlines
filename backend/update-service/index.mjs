import { S3Client, PutObjectCommand } from "@aws-sdk/client-s3";
import { GoogleGenAI } from "@google/genai";

const s3 = new S3Client({});

const now = new Date();
const today = now.toLocaleDateString("en-GB", {
  weekday: "long",
  day: "numeric",
  month: "long",
  year: "numeric",
  timeZone: "UTC"
}).replace(",", "");

const prompt = `Today's date: ${today}

STEP 1: RESEARCH & ANALYSIS (INTERNAL MONOLOGUE)
Before generating any JSON, you must search the web for real-world news events from the past 24 hours.
In your internal thought process, list at least 8-10 major global events, then filter them down to exactly 6 based on the SELECTION RULES below.

SELECTION RULES (CRITICAL)
Select exactly 6 distinct, high-impact real-world events from the past 24 hours.

ACCESSIBILITY & IMPACT PRIORITIZATION: Prioritize massive, universally relevant global events that define the day's cultural, market, or geopolitical landscape. Focus purely on where the key stories are happening. Avoid dense, highly technical, or academic macroeconomic data points unless they directly impact everyday global consumers.

OPERATIONAL INDEPENDENCE RULE: Every report must feature a completely different, standalone incident. You CANNOT include multiple updates, angles, or reactions regarding the same overarching flashpoint or crisis.

COMPONENT & STRUCTURAL RULES
OUTLOOK HEADLINE RULES: 
The headlineLines array must contain exactly 2 items: ["<COMPARATOR>", "<CONNECTOR>"].

COMPARATOR DYNAMIC SELECTION (DO NOT DEFAULT TO "HEIGHTENED"):
Evaluate the overall global news sentiment of today's top 6 stories relative to yesterday:
- If the dominant stories are predominantly optimistic/constructive (market rallies, peace progress, scientific breakthroughs), use positive terms: improved | better | stronger | higher | enhanced | more positive | more favorable
- If the dominant stories are mixed, steady, or incremental, use neutral terms: unchanged | stable | consistent | steady | muted | similar
- If tension, risk, or conflict is the primary narrative, use tension terms: elevated | heightened | intensified | amplified
- If downturns or negative developments dominate, use negative terms: worse | weaker | lower | reduced | diminished | more negative | less favorable

You MUST dynamically determine which comparator best fits today's news mix. Do NOT default to "heightened" unless today's news is demonstrably more tense/critical than standard baseline days.

CONNECTOR must be exactly one of: compared to | relative to | versus | in comparison to | than | from | since | when compared with

DESCRIPTION RULES:
outlook.description: Maximum of 1 sentence summarizing the overall global tone. Max 25 words.
report.description: Maximum of 1 sentence explaining the specific development and its immediate real-world impact. Max 25 words.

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
Return your response inside a valid JSON markdown block. Use this exact structure:

\`\`\`json
{
  "outlook": {
    "headlineLines": ["<COMPARATOR>", "<CONNECTOR>"],
    "date": "${today}",
    "description": "<summary of overall global tone, max 25 words>"
  },
  "reports": [
    {
      "id": "1",
      "headline": "<ultra-short headline, max 12 words>",
      "description": "<single sentence, max 25 words, no filler>",
      "impact": "<high | medium | low>"
    },
    {
      "id": "2",
      "headline": "<ultra-short headline, max 12 words>",
      "description": "<single sentence, max 25 words, no filler>",
      "impact": "<high | medium | low>"
    },
    {
      "id": "3",
      "headline": "<ultra-short headline, max 12 words>",
      "description": "<single sentence, max 25 words, no filler>",
      "impact": "<high | medium | low>"
    },
    {
      "id": "4",
      "headline": "<ultra-short headline, max 12 words>",
      "description": "<single sentence, max 25 words, no filler>",
      "impact": "<high | medium | low>"
    },
    {
      "id": "5",
      "headline": "<ultra-short headline, max 12 words>",
      "description": "<single sentence, max 25 words, no filler>",
      "impact": "<high | medium | low>"
    },
    {
      "id": "6",
      "headline": "<ultra-short headline, max 12 words>",
      "description": "<single sentence, max 25 words, no filler>",
      "impact": "<high | medium | low>"
    }
  ]
}
\`\`\`
`;

export const handler = async (event, context) => {
  const ai = new GoogleGenAI({ apiKey: process.env.GEMINI_API_KEY });

  const response = await ai.models.generateContent({
    model: "gemini-2.5-flash",
    contents: prompt,
    config: {
      systemInstruction: "You are a global news curation editor building a daily executive news dashboard for busy professionals who do not pay close attention to daily news cycle minutiae. The goal is to provide a highly accessible, clear summary of the most prominent, culturally impactful, and significant global news stories.",
      tools: [{ googleSearch: {} }]
    }
  });

  const text = response.text;

  // Extract JSON from markdown fence
  const match = text.match(/```json\s*(\{[\s\S]*\})\s*```/);
  if (!match) {
    throw new Error("No JSON block found in response: " + text);
  }

  const data = JSON.parse(match[1]);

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