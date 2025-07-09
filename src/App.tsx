import ContentPanel from "./components/content-panel";
import ThemeToggle from "./components/theme-toggle";
import type { ContentPanelProps } from "./types/content-panel.ts";

const panels: ContentPanelProps[] = [
  {
    headline: "Lorem ipsum dolor sit amet consectetur adipiscing elit",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-1.jpg",
    date: "Monday 24th June 2025",
    category: "Health & Wellness",
    align: "left",
  },
  {
    headline: "Sed ut perspiciatis unde omnis iste natus error sit voluptatem",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-2.jpg",
    date: "Saturday 15th March 2025",
    category: "Politics",
    align: "right",
  },
  {
    headline: "At vero eos et accusamus et iusto odio dignissimos ducimus",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-3.jpg",
    date: "Thursday 1st May 2025",
    category: "Business & Finance",
    align: "left",
  },
  {
    headline: "Ut enim ad minima veniam quis nostrum exercitationem ullam",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-4.jpg",
    date: "Tuesday 18th February 2025",
    category: "Arts & Culture",
    align: "left",
  },
  {
    headline: "Quis autem vel eum iure reprehenderit qui in ea voluptate velit",
    description:
      "Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem.",
    imageUrl: "/img-5.jpg",
    date: "Friday 11th April 2025",
    category: "Travel & Leisure",
    align: "right",
  },
];

function App() {
  return (
    <div className="snap-y snap-mandatory h-screen w-screen overflow-scroll dark:bg-zinc-900 hide-scrollbar">
      <div className="absolute right-0 bg-white dark:bg-zinc-900 p-4 rounded-bl-2xl z-100">
        <ThemeToggle />
      </div>

      {panels.map((panel, index) => (
        <ContentPanel key={index} {...panel} />
      ))}
    </div>
  );
}

export default App;
