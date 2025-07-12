import { useEffect, useState, useCallback } from "react";
import ContentPanel from "./components/panels/content-panel";
import ThemeToggle from "./components/theme-toggle";
import { alignment } from "./data/content";
import type { ContentPanelProps } from "./types/content-panel.ts";
import SkeletonPanel from "./components/panels/skeleton-panel.tsx";
import ErrorAlert from "./components/error-alert.tsx";
import AppPromoPanel from "./components/panels/app-promo-panel.tsx";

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
      className="snap-y snap-mandatory h-screen w-screen overflow-scroll dark:bg-zinc-900 hide-scrollbar"
      aria-busy={isLoading}
    >
      {isError && <ErrorAlert onRetry={fetchData} />}
      <ThemeToggle />

      <main tabIndex={-1} aria-live="polite" aria-label="Main content area">
        {isLoading || isError
          ? Array.from({ length: 5 }, (_, index) => (
              <SkeletonPanel
                key={index}
                align={alignment[index % alignment.length]}
              />
            ))
          : data.map((panel, index) => (
              <ContentPanel
                key={panel.id}
                {...panel}
                align={alignment[index]}
              />
            ))}
      </main>

      <AppPromoPanel />
    </div>
  );
}

export default App;
