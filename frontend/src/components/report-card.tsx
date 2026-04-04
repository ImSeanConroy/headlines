import SignalIcon from "./signal-icon";

interface ReportProps {
  impact: "high" | "medium" | "low";
  headline: string;
  description: string;
}

const ReportCard = ({ impact, headline, description }: ReportProps) => {
  return (
    // <div className="border border-zinc-200 dark:border-zinc-700 p-3 rounded-xl  bg-zinc-50 dark:bg-zinc-800/50">
    <div className="border border-zinc-200 dark:border-zinc-700 p-3 rounded-xl  bg-zinc-50 dark:bg-zinc-800/50 shadow-lg">
      <div className="flex flex-row items-start gap-4">
        <div className="flex flex-col gap-1">
          <h1 className="md:text-base font-medium leading-tight dark:text-white">
            {headline}
          </h1>
          <p className="text-base text-zinc-500 dark:text-zinc-400">
            {description}
          </p>
        </div>
        <div className="w-8 h-8 flex-shrink-0 flex items-center justify-center">
          <SignalIcon impact={impact} />
        </div>
      </div>
    </div>
  );
};

export default ReportCard;
