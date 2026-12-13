export interface DailyReport {
  outlook: Outlook | null;
  reports: Report[];
  fetchedAt: string;
}

export interface Outlook {
  headlineLines: string[];
  description: string;
  date: string;
}

export interface Report {
  id: string;
  headline: string;
  description: string;
  category: string;
  location: string;
  impact: "high" | "medium" | "low";
  imageUrl?: string;
}

export type SettingsView =
  | "settings"
  | "privacy"
  | "terms"
  | "support"
  | "contact"
  | "faq";
    