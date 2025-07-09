import ContentPanel from "./components/content-panel";
import ThemeToggle from "./components/theme-toggle";

function App() {
  return (
    <div className="snap-y snap-mandatory h-screen w-screen overflow-scroll dark:bg-zinc-900 hide-scrollbar">
      <div className="absolute right-0 bg-white dark:bg-zinc-900 p-4 rounded-bl-2xl z-100">
        <ThemeToggle />
      </div>

      <ContentPanel
        headline="Lorem ipsum dolor sit amet consectetur adipiscing elit"
        description="Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem."
        imageUrl="/img-1.jpg"
        align="left"
      />
      <ContentPanel
        headline="Sed ut perspiciatis unde omnis iste natus error sit voluptatem"
        description="Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem."
        imageUrl="/img-2.jpg"
        align="right"
      />
      <ContentPanel
        headline="At vero eos et accusamus et iusto odio dignissimos ducimus"
        description="Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem."
        imageUrl="/img-3.jpg"
        align="left"
      />
      <ContentPanel
        headline="Ut enim ad minima veniam quis nostrum exercitationem ullam"
        description="Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem."
        imageUrl="/img-1.jpg"
        align="left"
      />
      <ContentPanel
        headline="Quis autem vel eum iure reprehenderit qui in ea voluptate velit"
        description="Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet urna. Urna egestas lorem."
        imageUrl="/img-2.jpg"
        align="right"
      />
    </div>
  );
}

export default App;
