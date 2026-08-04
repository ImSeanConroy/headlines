import ReportCard from "./components/reports/report-card";
import ErrorSection from "./components/generic/error-section";
import LoadingSection from "./components/generic/loading-section";
import ThemeToggle from "./components/generic/theme-toggle";
import { useDailyReport } from "./hooks/useDailyReport";
import Settings from "./components/settings/settings";
import { useCookieConsent } from "./components/context/cookie-provider";
import { useEffect } from "react";
import ReactGA from "react-ga4";

const GA_MEASUREMENT_ID = import.meta.env.VITE_GA_MEASUREMENT_ID;

const MainContent = ({
  outlook,
  reports,
}: {
  outlook: any;
  reports: any[];
}) => {
  return (
    <div className="min-h-screen w-full flex justify-center items-center">
      <div className="max-w-[1500px] h-full w-full flex justify-center items-center p-4 md:p-6 xl:p-8 flex-col gap-10">
        <div className="grid grid-cols-1 lg:grid-cols-5 gap-8 md:gap-6 w-full h-full">
          <div className="flex flex-col justify-between h-full col-span-2 md:pt-2 md:pb-4 xl:px-4 md:[direction:ltr]">
            <div className="p-4">
              <div className="flex flex-col gap-3 pb-4">
                <p className="text-sm text-zinc-400 dark:text-zinc-500 font-medium tracking-wide uppercase letter-spacing-1">
                  {outlook ? outlook.date : ""}
                </p>
                {outlook && outlook.headlineLines && (
                  <div>
                    <h1 className="text-3xl lg:text-4xl font-semibold leading-tight dark:text-white text-zinc-900">
                      Today’s outlook is
                    </h1>
                    <h1 className="text-3xl lg:text-4xl font-semibold dark:text-white text-zinc-900">
                      <span className="text-zinc-500 dark:text-zinc-400 font-semibold">
                        {outlook.headlineLines[0].toLowerCase()}
                      </span>{" "}
                      {outlook.headlineLines[1].toLowerCase()} yesterday
                    </h1>
                  </div>
                )}
              </div>
              {outlook && outlook.description && (
                <p className="text-base md:text-md text-zinc-500 dark:text-zinc-400 leading-relaxed font-normal">
                  {outlook.description}
                </p>
              )}
              <div className="hidden lg:flex pt-5 gap-4">
                <ThemeToggle />
                <Settings />
              </div>
            </div>
            <div className="px-4 hidden text-sm text-zinc-500/50 dark:text-zinc-500 lg:flex flex-col gap-4">
              <p>Headlines are AI-generated summaries providing a quick overview of significant global developments, but they may omit context or later updates.</p>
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
        <div className="flex lg:hidden flex-col pt-5 gap-4 absolute right-6 top-0">
          <ThemeToggle />
          <Settings />
        </div>
      </div>
    </div>
  );
};

const App = () => {
  const { isLoading, isError, outlook, reports, fetchData } = useDailyReport();
  const { consent } = useCookieConsent();

  useEffect(() => {
    if (consent === "accepted" && GA_MEASUREMENT_ID) {
      ReactGA.initialize(GA_MEASUREMENT_ID);
      ReactGA.send({ hitType: "pageview", page: window.location.pathname });
    }
  }, [consent]);

  if (isLoading) {
    return <LoadingSection />;
  }

  if (isError) {
    return <ErrorSection onRetry={fetchData} />;
  }

  return <MainContent outlook={outlook} reports={reports} />;
};

export default App;
