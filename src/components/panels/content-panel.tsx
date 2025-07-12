import type { ContentPanelProps } from "../../types/content-panel.ts";

const ContentPanel = ({
  headline,
  description,
  imageUrl,
  date,
  category,
  align,
  location,
}: ContentPanelProps) => {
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
        <img
          src={imageUrl}
          alt={headline}
          loading="lazy"
          className="absolute inset-0 w-full h-full object-cover bg-zinc-200 dark:bg-zinc-800 dark:text-gray-400"
        />
        <div
          className={`flex flex-col gap-3 text-left w-[75%] lg:w-[60%] 2xl:w-[50%] p-7 pt-8 bg-white dark:bg-zinc-900 z-10 ${contentBoxMap[align]}`}
        >
          <h1 className="text-3xl md:text-5xl dark:text-white lg:text-5xl font-bold pb-2 uppercase">
            {headline}
          </h1>
          <p className="md:text-md dark:text-gray-500">{description}</p>
          <div className="flex flex-col gap-2 md:gap-0 md:flex-row md:divide-x md:divide-gray-500">
            <p className="md:pr-3 text-md text-gray-500">{date}</p>
            <p className="md:px-3 text-md text-gray-500">{location}</p>
            <p className="md:pl-3 text-md text-gray-500">{category}</p>
          </div>
        </div>
      </div>
    </div>
  );
};

export default ContentPanel;
