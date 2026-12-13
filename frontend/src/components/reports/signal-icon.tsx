import { AlertTriangle, AlertCircle, CheckCircle } from "lucide-react";
import { Badge } from "../ui/badge";
import { cn } from "@/lib/utils";

type Impact = "high" | "medium" | "low";

const IMPACT_CONFIG = {
  high: {
    Icon: AlertTriangle,
    label: "High",
    className:
      "border-red-200 bg-red-50 text-red-700 dark:border-red-500/30 dark:bg-red-500/10 dark:text-red-400",
  },
  medium: {
    Icon: AlertCircle,
    label: "Medium",
    className:
      "border-orange-200 bg-orange-50 text-orange-700 dark:border-orange-500/30 dark:bg-orange-500/10 dark:text-orange-400",
  },
  low: {
    Icon: CheckCircle,
    label: "Low",
    className:
      "border-green-200 bg-green-50 text-green-700 dark:border-green-500/30 dark:bg-green-500/10 dark:text-green-400",
  },
};

const SignalIcon = ({ impact }: { impact: Impact }) => {
  const config = IMPACT_CONFIG[impact] ?? IMPACT_CONFIG.low;
  const Icon = config.Icon;

  return (
    <Badge variant="outline" className={cn(config.className)}>
      <Icon strokeWidth={2.25} />
      {config.label}
      {/* Shortens to "High"/"Medium"/"Low" on narrow screens to leave room for the headline */}
      <span className="hidden sm:inline">impact</span>
    </Badge>
  );
};

export default SignalIcon;
