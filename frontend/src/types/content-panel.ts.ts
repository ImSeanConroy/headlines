export interface ContentPanelProps {
  id: string;
  headline: string;
  description: string;
  imageUrl: string;
  date: string;
  category: string;
  align: "left" | "right" | "center";
  location: string;
}
