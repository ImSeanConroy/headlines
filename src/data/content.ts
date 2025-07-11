import type { ContentPanelProps } from "../types/content-panel.ts";

export const content: Omit<ContentPanelProps, "align">[] = [
  {
    headline: "Lorem ipsum dolor sit amet consectetur adipiscing elit",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-1.jpg",
    date: "Monday 24th June 2025, 10:00 AM",
    category: "Health & Wellness",
    location: "New York, USA",
  },
  {
    headline: "Sed ut perspiciatis unde omnis iste natus error sit voluptatem",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-2.jpg",
    date: "Saturday 15th March 2025, 2:30 PM",
    category: "Politics",
    location: "Washington, D.C.",
  },
  {
    headline: "At vero eos et accusamus et iusto odio dignissimos ducimus",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-3.jpg",
    date: "Thursday 1st May 2025, 9:15 AM",
    category: "Business & Finance",
    location: "London, UK",
  },
  {
    headline: "Ut enim ad minima veniam quis nostrum exercitationem ullam",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-4.jpg",
    date: "Tuesday 18th February 2025, 4:00 PM",
    category: "Arts & Culture",
    location: "Paris, France",
  },
  {
    headline: "Quis autem vel eum iure reprehenderit qui in ea voluptate velit",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-5.jpg",
    date: "Friday 11th April 2025, 11:45 AM",
    category: "Travel & Leisure",
    location: "Bali, Indonesia",
  },
];

export const alignment: ContentPanelProps["align"][] = [
    "left",
    "right",
    "left",
    "left",
    "right",
  ];