export interface ContentPanelProps {
  id: string;
  headline: string;
  description: string;
  imageUrl: string;
  category: string;
  layout: "left" | "right";
  location: string;
  impact: "high" | "medium" | "low";
}
