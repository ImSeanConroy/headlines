import SignalIcon from "./signal-icon";
import { Card, CardDescription, CardTitle } from "../ui/card";

interface ReportProps {
  impact: "high" | "medium" | "low";
  headline: string;
  description: string;
}

const ReportCard = ({ impact, headline, description }: ReportProps) => {
  return (
    <Card className="justify-center gap-1.5 px-4 py-4 shadow-none transition-colors hover:bg-accent/40 sm:px-5 lg:flex-1">
      <div className="flex items-start gap-3 sm:items-center">
        {/* Headlines wrap on small screens rather than truncating to a few words */}
        <CardTitle className="min-w-0 flex-1 text-sm leading-snug font-medium sm:truncate md:text-base">
          {headline}
        </CardTitle>
        <SignalIcon impact={impact} />
      </div>

      <CardDescription>{description}</CardDescription>
    </Card>
  );
};

export default ReportCard;
