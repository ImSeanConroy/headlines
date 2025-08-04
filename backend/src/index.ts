import dotenv from "dotenv";
dotenv.config();

import express, { Request, Response } from "express";
import cors from "cors";

const app = express();

const PORT = process.env.PORT || 3000;
const CLIENT_ORIGIN = process.env.CLIENT_ORIGIN || "http://localhost:5173";

app.use(cors({ origin: CLIENT_ORIGIN }));

app.get("/headlines", (_req: Request, res: Response) => {
  res.json([
    {
      id: "1",
      headline: "Lorem ipsum dolor sit amet consectetur adipiscing elit",
      description:
        "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
      imageUrl: "/img-1.jpg",
      date: "Monday 24th June 2025, 10:00 AM",
      category: "Health & Wellness",
      location: "New York, USA",
    },
    {
      id: "2",
      headline: "Sed ut perspiciatis unde omnis iste natus error sit voluptatem",
      description:
        "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
      imageUrl: "/img-2.jpg",
      date: "Saturday 15th March 2025, 2:30 PM",
      category: "Politics",
      location: "Washington, D.C.",
    },
    {
      id: "3",
      headline: "At vero eos et accusamus et iusto odio dignissimos ducimus",
      description:
        "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
      imageUrl: "/img-3.jpg",
      date: "Thursday 1st May 2025, 9:15 AM",
      category: "Business & Finance",
      location: "London, UK",
    },
    {
      id: "4",
      headline: "Ut enim ad minima veniam quis nostrum exercitationem ullam",
      description:
        "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
      imageUrl: "/img-4.jpg",
      date: "Tuesday 18th February 2025, 4:00 PM",
      category: "Arts & Culture",
      location: "Paris, France",
    },
    {
      id: "5",
      headline: "Quis autem vel eum iure reprehenderit qui in ea voluptate velit",
      description:
        "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
      imageUrl: "/img-5.jpg",
      date: "Friday 11th April 2025, 11:45 AM",
      category: "Travel & Leisure",
      location: "Bali, Indonesia",
    },
  ]);
});

app.listen(PORT, () => {
  console.log(`Server listening on port ${PORT} (http://localhost:${PORT})`);
});
