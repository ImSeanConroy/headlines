import { useState, useCallback, useEffect } from "react";
import { useCookieConsent } from "../components/context/cookie-provider";
import type { Report } from "../types/report";
import { isCacheValidForCurrentRefreshWindow } from "../utils/refresh";

interface Outlook {
  headlineLines: string[];
  description: string;
  date: string;
}

interface UseDailyReportResult {
  isLoading: boolean;
  isError: boolean;
  outlook: Outlook | null;
  reports: Report[];
  fetchData: () => void;
}

interface CachedDailyReport {
  outlook: Outlook | null;
  reports: Report[];
  fetchedAt: string;
}

const CACHE_KEY = "headline_daily_report_cache";

const readCachedReport = (): CachedDailyReport | null => {
  if (typeof window === "undefined") {
    return null;
  }

  try {
    const rawValue = window.localStorage.getItem(CACHE_KEY);
    if (!rawValue) {
      return null;
    }

    const parsedValue = JSON.parse(rawValue) as Partial<CachedDailyReport>;
    if (!parsedValue.fetchedAt || !parsedValue.reports) {
      return null;
    }

    const fetchedAt = new Date(parsedValue.fetchedAt);
    if (Number.isNaN(fetchedAt.getTime())) {
      return null;
    }

    return {
      outlook: parsedValue.outlook ?? null,
      reports: parsedValue.reports,
      fetchedAt: fetchedAt.toISOString(),
    };
  } catch {
    return null;
  }
};

const writeCachedReport = (value: CachedDailyReport) => {
  if (typeof window === "undefined") {
    return;
  }

  try {
    window.localStorage.setItem(CACHE_KEY, JSON.stringify(value));
  } catch {
    // Ignore storage failures so the live fetch still succeeds.
  }
};

export function useDailyReport(): UseDailyReportResult {
  const { consent } = useCookieConsent();
  
  const cachedReport = consent === "accepted" ? readCachedReport() : null;
  const hasFreshCachedReport = cachedReport !== null && isCacheValidForCurrentRefreshWindow(new Date(cachedReport.fetchedAt));

  const [isLoading, setIsLoading] = useState(!hasFreshCachedReport);
  const [isError, setIsError] = useState(false);
  const [outlook, setOutlook] = useState<Outlook | null>(cachedReport?.outlook ?? null);
  const [reports, setReports] = useState<Report[]>(cachedReport?.reports ?? []);

  const fetchData = useCallback(async () => {
    const cachedValue = consent === "accepted" ? readCachedReport() : null;

    setIsLoading(true);
    setIsError(false);

    try {
      const response = await fetch(import.meta.env.VITE_API_URL);
      if (!response.ok) throw new Error("Failed to fetch data");

      const jsonData = await response.json();
      setOutlook(jsonData.outlook || null);
      setReports(jsonData.reports || []);

      if (consent === "accepted") {
        writeCachedReport({
          outlook: jsonData.outlook || null,
          reports: jsonData.reports || [],
          fetchedAt: new Date().toISOString(),
        });
      }
    } catch (error) {
      console.error("Fetch error:", error);

      if (cachedValue) {
        setOutlook(cachedValue.outlook);
        setReports(cachedValue.reports);
        return;
      }

      setIsError(true);
    } finally {
      setIsLoading(false);
    }
  }, [consent]);

  useEffect(() => {
    if (consent !== "accepted") {
      fetchData();
      return;
    }

    const cachedValue = readCachedReport();

    if (
      cachedValue &&
      isCacheValidForCurrentRefreshWindow(new Date(cachedValue.fetchedAt))
    ) {
      setOutlook(cachedValue.outlook);
      setReports(cachedValue.reports);
      setIsLoading(false);
      setIsError(false);
      return;
    }

    fetchData();
  }, [consent, fetchData]);

  return { isLoading, isError, outlook, reports, fetchData };
}
