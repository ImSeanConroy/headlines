import type { ReactNode } from "react";
import { cn } from "@/lib/utils";

interface AppFrameProps {
  children: ReactNode;
  className?: string;
}

// The bordered, rounded page container shared by the main, loading and error views.
// On small screens the page scrolls naturally; from `lg` up it locks to the viewport
// and each column scrolls independently.
const AppFrame = ({ children, className }: AppFrameProps) => {
  return (
    <div className="min-h-svh w-full p-2 sm:p-4 lg:h-svh lg:overflow-hidden">
      <div
        className={cn(
          "relative flex min-h-[calc(100svh-1rem)] w-full flex-col rounded-xl border bg-background sm:min-h-[calc(100svh-2rem)] lg:h-full lg:min-h-0 lg:overflow-hidden",
          className,
        )}
      >
        {children}
      </div>
    </div>
  );
};

export default AppFrame;
