import { useEffect, useState, useCallback } from "react";
import ThemeToggle from "./components/theme-toggle.tsx";
import ReportCard from "./components/report-card.tsx";

interface Report {
  id: string;
  headline: string;
  description: string;
  category: string;
  location: string;
  impact: "high" | "medium" | "low";
  imageUrl?: string;
}

function App() {
  const [isLoading, setIsLoading] = useState(true);
  const [isError, setIsError] = useState(false);
  const [outlook, setOutlook] = useState<{
    headlineLines: string[];
    description: string;
    date: string;
  } | null>(null);
  const [reports, setReports] = useState<Report[]>([]);

  const fetchData = useCallback(async () => {
    setIsLoading(true);
    setIsError(false);
    try {
      const response = await fetch(import.meta.env.VITE_API_URL);
      if (!response.ok) throw new Error("Failed to fetch data");
      const jsonData = await response.json();
      setOutlook(jsonData.outlook || null);
      setReports(jsonData.reports || []);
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
    <div className="max-w-[1500px] mx-auto my-auto snap-center snap-always h-full w-full p-8 flex items-stretch">
      <div className="grid grid-cols-1 lg:grid-cols-5 gap-8 md:gap-6 w-full h-full">
        <div className="flex flex-col justify-between h-full col-span-2 md:pt-2 md:pb-4 md:px-4 md:[direction:ltr]">
          <div className="p-4">
            <div className="flex flex-col gap-3 pb-4">
              <p className="text-xs text-zinc-400 dark:text-zinc-500 font-medium tracking-wide uppercase letter-spacing-1">
                {outlook ? outlook.date : ""}
              </p>
              {outlook && outlook.headlineLines && (
                <div>
                  <h1 className="text-2xl md:text-4xl font-semibold leading-tight dark:text-white text-zinc-900">
                    Today’s outlook is
                  </h1>
                  <h1 className="text-2xl md:text-4xl font-semibold dark:text-white text-zinc-900">
                    <span className="text-zinc-500 dark:text-zinc-400 font-semibold">
                      {outlook.headlineLines[0]}
                    </span>{" "}
                    {outlook.headlineLines[1]}{" "} yesterday
                  </h1>
                </div>
              )}
            </div>

            {outlook && outlook.description && (
              <p className="text-base md:text-md text-zinc-500 dark:text-zinc-400 leading-relaxed pb-4 font-normal">
                {outlook.description}
              </p>
            )}

            <ThemeToggle />
          </div>

          {/* Footer */}
          <div className="hidden lg:flex flex-row gap-5 text-xs text-zinc-500/50 dark:text-zinc-500">
            <p className="cursor-pointer hover:underline">Cookies</p>
            <p className="cursor-pointer hover:underline">Privacy Policy</p>
            <p className="cursor-pointer hover:underline">Terms of Service</p>
            <p className="cursor-pointer hover:underline">FAQ</p>
            <p className="cursor-pointer hover:underline">Contact</p>
            <p className="cursor-pointer hover:underline">Support</p>
          </div>
        </div>

        <div className="w-full h-full min-h-70 rounded-xl col-span-3 md:[direction:ltr]">
          <div className="flex flex-col gap-3 border border-zinc-200 dark:border-zinc-700 p-4 rounded-3xl shadow-xl">
            {reports.map((report) => (
              <ReportCard
                key={report.id}
                impact={report.impact}
                headline={report.headline}
                description={report.description}
              />
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}

export default App;
