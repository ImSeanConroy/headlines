import type { ContentPanelProps } from "../types/content-panel.ts.ts";
import SignalIcon from "./signal-icon.tsx";

const ContentPanel = ({
  headline,
  description,
  imageUrl,
  category,
  layout = "left",
  location,
  impact,
}: ContentPanelProps) => {
  const isRight = layout === "right";

  return (
    <div className="snap-center snap-always h-screen w-full overflow-hidden p-8 flex items-stretch">
      <div
        className={`grid grid-cols-1 md:grid-cols-5 gap-8 md:gap-6 w-full h-full ${
          isRight ? "md:[direction:rtl]" : ""
        }`}
      >
        <div className="flex flex-col justify-between h-full col-span-2 md:pt-2 md:pb-4 md:px-4 md:[direction:ltr]">
          <SignalIcon impact={impact} />

          <div>
            <h1 className="text-xl md:text-2xl lg:text-4xl font-medium leading-tight pb-4 dark:text-white">
              {headline}
            </h1>

            <p className="text-base md:text-md text-gray-600 dark:text-gray-400 pb-6 max-w-lg">
              {description}
            </p>

            <div className="flex flex-wrap items-center text-sm text-gray-500 dark:text-gray-400 gap-2 md:gap-4">
              <span>{location}</span>
              <span className="hidden md:inline">•</span>
              <span>{category}</span>
            </div>
          </div>
        </div>

        <div className="w-full h-full min-h-70 bg-zinc-200 dark:bg-zinc-800 rounded-xl col-span-3 md:[direction:ltr]">
          {imageUrl && (
            <img
              src={imageUrl}
              alt={headline}
              className="w-full h-full object-cover rounded-xl"
            />
          )}
        </div>
      </div>
    </div>
  );
};

export default ContentPanel;
