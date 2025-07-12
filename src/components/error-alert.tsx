interface ErrorAlertProps {
  onRetry: () => void;
}

const ErrorAlert = ({ onRetry }: ErrorAlertProps) => {
  return (
    <div
      className="absolute left-1/2 -translate-x-1/2 w-[65%] md:w-[65%] lg:w-[50%] 2xl:w-[50%] bg-white dark:bg-zinc-900 p-4 rounded-b-2xl z-[100]"
      role="alert"
      aria-live="assertive"
    >
      <div
        className="bg-rose-500 px-4 py-4 rounded-2xl flex flex-col md:flex-row md:items-center md:justify-between gap-4"
        role="alert"
        aria-live="assertive"
      >
        <p className="text-white md:text-base" id="error-message">
          We encountered a problem while loading today’s headlines. Please check
          your internet connection, try again, or come back later.
        </p>
        <button
          onClick={onRetry}
          className="px-4 py-3 cursor-pointer bg-white text-rose-600 font-semibold rounded-xl hover:bg-rose-100"
          aria-describedby="error-message"
        >
          Retry
        </button>
      </div>
    </div>
  );
};

export default ErrorAlert;
