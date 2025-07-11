import { useEffect, useState, useCallback } from "react";
import ContentPanel from "./components/content-panel";
import ThemeToggle from "./components/theme-toggle";
import { alignment, content } from "./data/content";
import type { ContentPanelProps } from "./types/content-panel.ts";
import SkeletonPanel from "./components/skeleton-panel.tsx";

function App() {
  const [isLoading, setIsLoading] = useState(true);
  const [isError, setIsError] = useState(false);
  const [data, setData] = useState<Array<Omit<ContentPanelProps, "align">>>([]);

  const fetchData = useCallback(async () => {
    setIsLoading(true);
    setIsError(false);

    try {
      await new Promise((resolve) => setTimeout(resolve, 2000));
      const success = true;
      if (success) {
        setData(content);
      } else {
        throw new Error("Simulated fetch failure");
      }
    } catch (error) {
      setIsError(true);
    } finally {
      setIsLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchData();
  }, [fetchData]);

  const renderSkeletonPanels = () =>
    [0, 1, 2].map((_, index) => (
      <SkeletonPanel key={index} align={alignment[index % alignment.length]} />
    ));

  if (isLoading) {
    return (
      <div className="snap-y snap-mandatory h-screen w-screen overflow-scroll dark:bg-zinc-900 hide-scrollbar">
        <div className="absolute right-0 bg-white dark:bg-zinc-900 p-4 rounded-bl-2xl z-100">
          <ThemeToggle />
        </div>
        {renderSkeletonPanels()}
      </div>
    );
  }

  if (isError) {
    return (
      <div className="snap-y snap-mandatory h-screen w-screen overflow-scroll dark:bg-zinc-900 hide-scrollbar">
        <div className="absolute left-0 bg-white dark:bg-zinc-900 p-4 rounded-br-2xl z-100 w-[75%] lg:w-[60%] 2xl:w-[50%] error-drop-in">
          <div className="bg-rose-500 px-4 py-4 rounded-2xl flex flex-col md:flex-row md:items-center md:justify-between gap-4">
            <p className="text-white md:text-base">
              We encountered a problem while loading today’s headlines. Please
              check your internet connection or try again, or come back later.
            </p>
            <button
              onClick={fetchData}
              className="px-4 py-3 cursor-pointer bg-white text-rose-600 font-semibold rounded-xl hover:bg-rose-100 transition"
            >
              Retry
            </button>
          </div>
        </div>
        <div className="absolute right-0 bg-white dark:bg-zinc-900 p-4 rounded-bl-2xl z-100">
          <ThemeToggle />
        </div>
        {renderSkeletonPanels()}
      </div>
    );
  }

  return (
    <div className="snap-y snap-mandatory h-screen w-screen overflow-scroll dark:bg-zinc-900 hide-scrollbar">
      <div className="absolute right-0 bg-white dark:bg-zinc-900 p-4 rounded-bl-2xl z-100">
        <ThemeToggle />
      </div>

      {data.map((panel, index) => (
        <ContentPanel key={index} {...panel} align={alignment[index]} />
      ))}
    </div>
  );
}

export default App;
