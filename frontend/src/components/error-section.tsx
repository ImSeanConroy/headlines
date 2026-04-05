import { AlertTriangle } from "lucide-react";

const ErrorSection = ({ onRetry }: { onRetry: () => void }) => {
  return (
    <div className="flex flex-col items-center justify-center h-screen text-center">
      <div className="flex items-center justify-center w-8 h-8 sm:w-10 sm:h-10 rounded-xl border bg-red-100 dark:bg-red-900/50 border-red-200 dark:border-red-700/50">
        <AlertTriangle
          size={24}
          strokeWidth={2}
          className="text-red-600 dark:text-red-500"
        />
      </div>
      <p className="text-lg font-medium text-zinc-700 dark:text-zinc-300 pt-3 pb-1">
        Unable to load today’s outlook
      </p>
      <p className="text-sm text-zinc-500 dark:text-zinc-400 max-w-xs">
        Something went wrong while fetching the latest reports. Please try again.
      </p>
      <button
        onClick={onRetry}
        className="mt-4 px-4 py-2 text-sm font-medium rounded-lg bg-zinc-900 text-white dark:bg-white dark:text-zinc-900 hover:opacity-90 transition cursor-pointer"
      >
        Try again
      </button>
    </div>
  );
}

export default ErrorSection;