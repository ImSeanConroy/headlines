import { LoaderCircle } from "lucide-react";

const LoadingSection = () => {
  return (
    <div className="flex flex-col items-center justify-center h-screen">
      <div className="flex items-center justify-center w-8 h-8 sm:w-10 sm:h-10 rounded-xl border bg-zinc-100 dark:bg-zinc-900/50 border-zinc-200 dark:border-zinc-700/50">
        <LoaderCircle
          size={24}
          strokeWidth={2}
          className="text-zinc-500 dark:text-zinc-400 animate-spin"
        />
      </div>
      <p className="text-lg font-medium text-zinc-700 dark:text-zinc-300 pt-3 pb-1">
        Loading today outlook...
      </p>
      <p className="text-sm text-zinc-500 dark:text-zinc-400">
        Gathering the latest reports and insights
      </p>
    </div>
  );
}

export default LoadingSection;