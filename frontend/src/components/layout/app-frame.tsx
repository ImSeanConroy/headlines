import type { ReactNode } from "react";
import { cn } from "@/lib/utils";

interface AppFrameProps {
  children: ReactNode;
  className?: string;
}

const AppFrame = ({ children, className }: AppFrameProps) => {
  return (
    <div className="flex min-h-svh w-full items-center justify-center p-2 sm:p-4 lg:h-svh lg:overflow-hidden">
      <div
        className={cn(
          "relative flex min-h-[calc(100svh-1rem)] max-h-[750px] max-w-[1500px] w-full flex-col rounded-xl border bg-background sm:min-h-[calc(100svh-2rem)] lg:h-full lg:min-h-0 lg:overflow-hidden",
          className,
        )}
      >
        {children}
      </div>
    </div>
  );
};

export default AppFrame;