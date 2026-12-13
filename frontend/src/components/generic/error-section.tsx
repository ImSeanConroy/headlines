import { AlertTriangle, RotateCw } from "lucide-react";

import { Button } from "@/components/ui/button";

import AppFrame from "@/components/layout/app-frame";
import SiteHeader from "@/components/layout/site-header";
import Footer from "@/components/footer";

const ErrorSection = ({ onRetry }: { onRetry: () => void }) => {
  return (
    <AppFrame>
      <div className="flex flex-1 flex-col gap-5 px-5 py-5 md:gap-6 md:px-10 md:pt-8">
        <SiteHeader />

        <main className="flex flex-1 items-center justify-center py-10">
          <div role="alert" className="flex max-w-sm flex-col items-center gap-4 text-center">
            <div className="flex h-10 w-10 items-center justify-center rounded-xl border border-red-200 bg-red-50 text-red-700 dark:border-red-500/30 dark:bg-red-500/10 dark:text-red-400">
              <AlertTriangle className="h-5 w-5" strokeWidth={2.25} />
            </div>

            <div className="flex flex-col gap-1.5">
              <h1 className="text-xl font-medium sm:text-2xl">
                Unable to load today’s outlook
              </h1>
              <p className="text-sm text-muted-foreground">
                Something went wrong while fetching the latest reports. Please try again.
              </p>
            </div>

            <Button type="button" variant="outline" className="cursor-pointer" onClick={onRetry}>
              <RotateCw className="h-3 w-3" />
              Try again
            </Button>
          </div>
        </main>

        <Footer spaced className="border-t pt-3 md:border-t-0 md:pt-0" />
      </div>
    </AppFrame>
  );
};

export default ErrorSection;
