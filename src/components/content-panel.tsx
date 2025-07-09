interface ContentPanelProps {
  headline: string;
  description: string;
  imageUrl: string;
  align: "left" | "right";
}

const ContentPanel = ({ headline, description, imageUrl, align }: ContentPanelProps) => {
  const contentAlignment =
    align === "right" ? "items-end" : "items-start";
  const contentBoxClass =
    align === "right"
      ? "rounded-tl-2xl pl-8"
      : "rounded-tr-2xl pr-8";

  return (
    <div className="snap-center snap-always h-screen overflow-hidden p-4">
      <div
        className={`relative flex flex-col justify-end h-full rounded-2xl overflow-hidden ${contentAlignment}`}
      >
        <img
          src={imageUrl}
          alt="Background"
          className="absolute inset-0 w-full h-full object-cover"
        />

        <div
          className={`relative text-left w-[75%] lg:w-[60%] p-7 pt-8 bg-white dark:bg-zinc-900 z-10 ${contentBoxClass}`}
        >
          <h1 className="text-4xl md:text-5xl dark:text-white lg:text-5xl font-bold pb-2 uppercase">
            {headline}
          </h1>
          <p className="pt-2 md:text-md dark:text-gray-500">{description}</p>
        </div>
      </div>
    </div>
  );
};

export default ContentPanel;
