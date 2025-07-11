const SkeletonPanel = ({ align }: { align: "left" | "right" | "center" }) => {
  const alignmentMap = {
    left: "items-start",
    right: "items-end",
    center: "items-center",
  };
  const contentBoxMap = {
    left: "rounded-tr-2xl pr-8",
    right: "rounded-tl-2xl pl-8",
    center: "rounded-t-xl px-8",
  };

  return (
    <div className="snap-center snap-always h-screen overflow-hidden p-4">
      <div
        className={`relative flex flex-col justify-end h-full rounded-2xl overflow-hidden ${alignmentMap[align]}`}
      >
        <div className="absolute inset-0 w-full h-full bg-zinc-200 dark:bg-zinc-800 animate-pulse" />

        <div
          className={`flex flex-col gap-3 w-[75%] lg:w-[60%] 2xl:w-[50%] p-7 pt-8 bg-white dark:bg-zinc-900 z-10 ${contentBoxMap[align]}`}
        >
          <div className="space-y-3 pb-4">
            <div className="h-6 md:h-11 w-[95%] bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse" />
            <div className="h-6 md:h-11 w-[95%] bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse md:hidden" />
            <div className="h-6 md:h-11 w-3/4 bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse" />
          </div>

          <div className="h-4 w-full bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse" />
          <div className="h-4 w-full bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse md:hidden" />
          <div className="h-4 w-full bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse md:hidden" />
          <div className="h-4 w-5/6 bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse" />

          <div className="flex flex-col md:flex-row space-y-3 md:space-x-6 mt-2">
            <div className="h-4 w-50 bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse" />
            <div className="h-4 w-30 bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse" />
            <div className="h-4 w-30 bg-zinc-300 dark:bg-zinc-700 rounded animate-pulse" />
          </div>
        </div>
      </div>
    </div>
  );
};

export default SkeletonPanel;
