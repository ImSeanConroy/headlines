import { useEffect, useState, useCallback } from "react";
import ContentPanel from "./components/content-panel.tsx";
import { alignment } from "./data/content";
import type { ContentPanelProps } from "./types/content-panel.ts";
import ThemeToggle from "./components/theme-toggle.tsx";
import SignalIcon from "./components/signal-icon.tsx";

function App() {
  const [isLoading, setIsLoading] = useState(true);
  const [isError, setIsError] = useState(false);
  const [data, setData] = useState<Array<Omit<ContentPanelProps, "align">>>([]);

  const fetchData = useCallback(async () => {
    setIsLoading(true);
    setIsError(false);
    try {
      const response = await fetch(import.meta.env.VITE_API_URL);
      if (!response.ok) throw new Error("Failed to fetch data");

      const jsonData = await response.json();
      setData(jsonData);
    } catch (error) {
      console.error("Fetch error:", error);
      setIsError(true);
    } finally {
      setIsLoading(false);
    }
  }, []);

  useEffect(() => {
    fetchData();
  }, [fetchData]);

  return (
    <div
      className="max-w-[1600px] mx-auto snap-y snap-mandatory h-screen w-screen overflow-scroll dark:bg-zinc-900 hide-scrollbar"
      aria-busy={isLoading}
    >
      {isError && <p>{isError}</p>}

      <div className="snap-center snap-always h-screen w-full overflow-hidden p-8 flex items-stretch">
        <div className={`w-full h-full`}>
          <div className="flex flex-col justify-between h-full col-span-2 md:py-4 md:px-4  md:[direction:ltr]">
            <div className="text-sm text-gray-500 dark:text-gray-400 tracking-wide flex justify-between">
              <div className="flex items-center gap-4">
                <SignalIcon impact="high" />
                <p className="text-sm md:text-base text-gray-400 dark:text-gray-500 max-w-md leading-relaxed">
                  Wednesday 1st April, 2026
                </p>
              </div>
              <div></div>
              <ThemeToggle />
            </div>

            <div className="flex flex-col md:flex-row gap-10 justify-between items-start md:items-end order-1">
              <div className="space-y-6">
                <div className="leading-[1.05] font-medium">
                  <div className="text-3xl md:text-4xl lg:text-5xl text-gray-900 dark:text-white">
                    Today’s outlook is
                  </div>
                  <div className="text-3xl md:text-4xl lg:text-5xl text-gray-900/40 dark:text-gray-500">
                    stronger
                  </div>
                  <div className="text-3xl md:text-4xl lg:text-5xl text-gray-900 dark:text-white">
                    than yesterday
                  </div>
                </div>
                <p className="text-base md:text-lg text-gray-600 dark:text-gray-400 max-w-md leading-relaxed">
                  Markets remain steady while geopolitical tensions and
                  macroeconomic signals continue to shape investor sentiment.
                </p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <main tabIndex={-1} aria-live="polite" aria-label="Main content area">
        {isLoading || isError ? (
          <p>Loading...</p>
        ) : (
          data.map((panel, index) => (
            <ContentPanel key={panel.id} {...panel} layout={alignment[index]} />
          ))
        )}
      </main>

      {/* <Footer /> */}
    </div>
  );
}

export default App;
