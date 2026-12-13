import ErrorSection from "./components/generic/error-section";
import LoadingSection from "./components/generic/loading-section";
import ThemeToggle from "./components/generic/theme-toggle";
import { useDailyReport, type Outlook } from "./hooks/useDailyReport";
import Settings from "./components/settings/settings";
import { useCookieConsent } from "./components/context/cookie-provider";
import { useEffect } from "react";
import ReactGA from "react-ga4";
import { FaApple } from "react-icons/fa";
import { Button } from "./components/ui/button";
import Footer from "./components/footer";
import ReportCard from "./components/reports/report-card";
import type { Report } from "./types/report";
import ShareButton from "./components/generic/share-button";
import AppFrame from "./components/layout/app-frame";
import SiteHeader from "./components/layout/site-header";

const GA_MEASUREMENT_ID = import.meta.env.VITE_GA_MEASUREMENT_ID;

const MainContent = ({
  outlook,
  reports,
}: {
  outlook: Outlook;
  reports: Report[];
}) => {
  const outlookPhrase = `${outlook.headlineLines[0]} ${outlook.headlineLines[1]}`.toLowerCase();

  return (
    <AppFrame className="lg:flex-row">
      {/* Left column: header, outlook and (desktop) footer */}
      <div className="relative z-10 flex w-full flex-col gap-5 px-5 py-5 md:gap-6 md:px-10 md:pt-8 lg:h-full lg:w-[45%] lg:overflow-y-auto">
        <SiteHeader />

        <main className="flex flex-1 items-center py-4 lg:min-h-0 lg:py-0 lg:pb-10">
          <div className="flex flex-col gap-6 md:gap-7">
            <h1 className="text-3xl sm:text-4xl xl:text-5xl">
              Today’s outlook is{" "}
              <span className="text-zinc-500 dark:text-zinc-400">
                {outlook.headlineLines[0].toLowerCase()}
              </span>{" "}
              {outlook.headlineLines[1].toLowerCase()} yesterday
            </h1>

            <div className="flex flex-col gap-4">
              <p className="max-w-lg text-sm text-muted-foreground">
                {outlook.description}
              </p>
                            <p className="max-w-lg text-sm text-muted-foreground">
                {outlook.date}
              </p>
              <div className="flex flex-wrap gap-2 sm:gap-3">
                <Button type="button" className="cursor-pointer" variant="outline">
                  <FaApple className="h-3 w-3" />
                  Mobile coming soon
                </Button>
                <ShareButton
                  label="Share"
                  title="Headlines — Just the important stuff."
                  text={`Today's outlook is ${outlookPhrase} yesterday. ${outlook.description}`}
                />
                <ThemeToggle />
                <Settings />
              </div>
            </div>
          </div>
        </main>

        <Footer className="hidden lg:block py-4" />
      </div>

      {/* Right column: report cards fill the full height on desktop and scroll if they overflow */}
      <section
        aria-label="Today's reports"
        className="flex w-full flex-col gap-3 px-5 pb-5 md:px-10 lg:h-full lg:w-[55%] lg:overflow-y-auto lg:py-6 lg:pl-0"
      >
        {reports.slice(0, 5).map((report) => (
          <ReportCard
            key={report.id}
            impact={report.impact}
            headline={report.headline}
            description={report.description}
          />
        ))}
      </section>

      {/* On small screens the footer moves below the report cards */}
      <Footer className="px-6 py-3 md:px-10 pb-10 lg:hidden" />
    </AppFrame>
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

  if (!outlook) {
    return <ErrorSection onRetry={fetchData} />;
  }

  return <MainContent outlook={outlook} reports={reports} />;
};

export default App;
