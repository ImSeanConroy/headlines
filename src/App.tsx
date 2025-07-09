import ContentPanel from "./components/content-panel";

function App() {
  return (
    <div className="snap-y snap-mandatory h-screen w-screen overflow-scroll">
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
    </div>
  );
}

export default App;
