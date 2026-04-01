import dotenv from "dotenv";
dotenv.config();

import express, { Request, Response } from "express";
import cors from "cors";

const app = express();

const PORT = process.env.PORT || 3000;
const CLIENT_ORIGIN = process.env.CLIENT_ORIGIN || "http://localhost:5173";

app.use(cors({ origin: CLIENT_ORIGIN }));

app.get("/reports", (_req: Request, res: Response) => {
  res.json([
    {
      id: "1",
      headline: "Massive Earthquake Rocks Turkey and Syria",
      description:
        "A 7.8 magnitude earthquake struck southeastern Turkey and northwestern Syria early this morning, causing widespread destruction, thousands injured, and triggering emergency responses across the region. Rescue operations are underway.",
      imageUrl: "/earthquake.jpg",
      date: "Friday 28th March 2026, 6:45 AM",
      category: "Natural Disaster",
      location: "Turkey & Syria",
      impact: "high"
    },
    {
      id: "2",
      headline: "Conflict Escalates in Eastern Ukraine",
      description:
        "Fierce fighting has intensified in eastern Ukraine, with multiple towns affected by artillery strikes. Civilians are being evacuated as international calls for ceasefire grow louder. Humanitarian aid is urgently needed.",
      imageUrl: "/ukraine-conflict.jpg",
      date: "Thursday 27th March 2026, 3:30 PM",
      category: "War & Conflict",
      location: "Donetsk, Ukraine",
      impact: "high"
    },
    {
      id: "3",
      headline: "Major Floods Submerge Parts of India",
      description:
        "Heavy monsoon rains have caused rivers to overflow in northern India, displacing thousands and damaging infrastructure. Rescue teams are using boats to evacuate affected communities. Relief operations are ongoing.",
      imageUrl: "/india-floods.jpg",
      date: "Wednesday 26th March 2026, 11:00 AM",
      category: "Natural Disaster",
      location: "Uttar Pradesh, India",
      impact: "medium"
    },
    {
      id: "4",
      headline: "Terror Attack at Market in Nairobi",
      description:
        "An explosion in a busy market in Nairobi, Kenya, has killed at least 20 people and injured dozens more. Authorities have launched a full investigation and security has been heightened across the city.",
      imageUrl: "/nairobi-attack.jpg",
      date: "Tuesday 25th March 2026, 8:15 PM",
      category: "Terrorism",
      location: "Nairobi, Kenya",
      impact: "medium"
    },
    {
      id: "5",
      headline: "Wildfires Rage Across California",
      description:
        "Record-breaking heatwaves have fueled wildfires across northern California, forcing thousands to evacuate. Firefighters are battling multiple fronts as communities brace for further destruction.",
      imageUrl: "/california-wildfires.jpg",
      date: "Monday 24th March 2026, 5:00 PM",
      category: "Natural Disaster",
      location: "California, USA",
      impact: "low"
    },
  ]);
});

app.listen(PORT, () => {
  console.log(`Server listening on port ${PORT} (http://localhost:${PORT})`);
});
