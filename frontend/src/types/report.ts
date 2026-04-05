export interface Report {
  id: string;
  headline: string;
  description: string;
  category: string;
  location: string;
  impact: "high" | "medium" | "low";
  imageUrl?: string;
}
