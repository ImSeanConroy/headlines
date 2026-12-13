import { Card } from "@/components/ui/card";

import AppFrame from "@/components/layout/app-frame";
import SiteHeader from "@/components/layout/site-header";
import Footer from "@/components/footer";

const SKELETON_CARD_COUNT = 5;

const Bar = ({ className }: { className: string }) => (
  <div className={`animate-pulse rounded-md bg-muted ${className}`} />
);

// Skeleton that mirrors the main layout so the page doesn't jump once data arrives.
const LoadingSection = () => {
  return (
    <AppFrame className="lg:flex-row">
      <div role="status" className="sr-only">
        Loading today’s outlook…
      </div>

      {/* Left column: header, outlook placeholder and footer */}
      <div className="flex w-full flex-col gap-5 px-5 py-5 md:gap-6 md:px-10 md:pt-8 lg:h-full lg:w-[45%]" aria-hidden="true">
        <SiteHeader />

        <div className="flex flex-1 items-center py-4 lg:py-0 lg:pb-10">
          <div className="flex w-full max-w-lg flex-col gap-6">
            <div className="flex flex-col gap-3">
              <Bar className="h-9 w-11/12 sm:h-10 xl:h-12" />
              <Bar className="h-9 w-3/4 sm:h-10 xl:h-12" />
              <Bar className="h-9 w-1/2 sm:h-10 xl:h-12" />
            </div>
            <div className="flex flex-col gap-2">
              <Bar className="h-3.5 w-full" />
              <Bar className="h-3.5 w-5/6" />
            </div>
            <div className="flex flex-wrap gap-2 sm:gap-3">
              <Bar className="h-9 w-40" />
              <Bar className="h-9 w-9" />
              <Bar className="h-9 w-9" />
              <Bar className="h-9 w-9" />
            </div>
          </div>
        </div>

        <Footer className="hidden lg:block" />
      </div>

      {/* Right column: report card placeholders */}
      <section className="flex w-full flex-col gap-3 px-5 pb-5 md:px-10 lg:h-full lg:w-[55%] lg:py-6 lg:pl-0" aria-hidden="true">
        {Array.from({ length: SKELETON_CARD_COUNT }, (_, index) => (
          <Card key={index} className="justify-center gap-3 px-5 py-4 shadow-none lg:flex-1">
            <div className="flex items-center gap-3">
              <Bar className="h-4 flex-1" />
              <Bar className="h-5 w-20" />
            </div>
            <div className="flex flex-col gap-2">
              <Bar className="h-3 w-full" />
              <Bar className="h-3 w-2/3" />
            </div>
          </Card>
        ))}
      </section>

      <Footer className="border-t px-5 py-4 md:px-10 lg:hidden" />
    </AppFrame>
  );
};

export default LoadingSection;
