import { AlertTriangle, AlertCircle, CheckCircle } from "lucide-react";

const IMPACT_CONFIG = {
  high: {
    Icon: AlertTriangle,
    color: "text-red-600 dark:text-red-500",
    bg: "bg-red-100 dark:bg-red-900/50 border-red-200 dark:border-red-700/50",
  },
  medium: {
    Icon: AlertCircle,
    color: "text-orange-600 dark:text-orange-500",
    bg: "bg-orange-100 dark:bg-orange-900/50 border-orange-200 dark:border-orange-700/50",
  },
  low: {
    Icon: CheckCircle,
    color: "text-green-600 dark:text-green-500",
    bg: "bg-green-100 dark:bg-green-900/50 border-green-200 dark:border-green-700/50",
  },
};

const SignalIcon = ({ impact }: { impact: "high" | "medium" | "low" }) => {
  const config = IMPACT_CONFIG[impact] ?? IMPACT_CONFIG.low;
  const Icon = config.Icon;

  return (
    <div
      className={`flex items-center justify-center w-8 h-8 sm:w-7 sm:h-7 rounded-lg border ${config.bg}`}
    >
      <Icon size={16} strokeWidth={2.5} className={config.color} />
    </div>
  );
};

export default SignalIcon;


// import { AlertTriangle, AlertCircle, CheckCircle } from "lucide-react";

// const IMPACT_CONFIG = {
//   high: {
//     Icon: AlertTriangle,
//     color: "text-red-600 dark:text-red-500",
//     bg: "bg-red-100 dark:bg-red-900/50 border-red-200 dark:border-red-700/50",
//   },
//   medium: {
//     Icon: AlertCircle,
//     color: "text-orange-600 dark:text-orange-500",
//     bg: "bg-orange-100 dark:bg-orange-900/50 border-orange-200 dark:border-orange-700/50",
//   },
//   low: {
//     Icon: CheckCircle,
//     color: "text-green-600 dark:text-green-500",
//     bg: "bg-green-100 dark:bg-green-900/50 border-green-200 dark:border-green-700/50",
//   },
// };

// const SignalIcon = ({ impact }: { impact: "high" | "medium" | "low" }) => {
//   const config = IMPACT_CONFIG[impact] ?? IMPACT_CONFIG.low;
//   const Icon = config.Icon;

//   return (
//     <div
//       className={`flex items-center justify-center w-12 h-12 sm:w-12 sm:h-12 rounded-xl border ${config.bg}`}
//     >
//       <Icon size={24} strokeWidth={1.5} className={config.color} />
//     </div>
//   );
// };

// export default SignalIcon;
