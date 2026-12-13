import { useEffect } from "react";
import { useQuery } from '@tanstack/react-query'
import ReactGA from "react-ga4";

import type { DailyReport } from "./types/index";
import ReportPage from "./pages/report-page";
import ErrorSection from "./components/generic/error-section";
import LoadingSection from "./components/generic/loading-section";
import { useCookieConsent } from "./components/context/cookie-provider";

const GA_MEASUREMENT_ID = import.meta.env.VITE_GA_MEASUREMENT_ID;

async function fetchReport(): Promise<DailyReport> {
  const response = await fetch(import.meta.env.VITE_API_URL);
  if (!response.ok) throw new Error("Failed to fetch data");
  return response.json()
}

const App = () => {
  const {
    data, isLoading, error } = useQuery({
    queryKey: ['report'],
    queryFn: fetchReport,
  })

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

  if (error) {
    return <ErrorSection onRetry={fetchReport} />;
  }

  if (!data?.outlook || !data?.reports) {
    return <ErrorSection onRetry={fetchReport} />;
  }

  return <ReportPage outlook={data.outlook} reports={data.reports} />;
};

export default App;
