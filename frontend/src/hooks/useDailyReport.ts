import { useState, useCallback, useEffect } from "react";
import type { Report } from "../types/report";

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

export function useDailyReport(): UseDailyReportResult {
  const [isLoading, setIsLoading] = useState(true);
  const [isError, setIsError] = useState(false);
  const [outlook, setOutlook] = useState<Outlook | null>(null);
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

  return { isLoading, isError, outlook, reports, fetchData };
}
