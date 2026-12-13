import { cn } from "@/lib/utils";

const SiteHeader = ({ className }: { className?: string }) => {
  return (
    <header className={cn("flex justify-start", className)}>
      <a href="/" className="flex items-center gap-3 text-xl font-semibold">
        <img src="/favicon.svg" alt="" aria-hidden="true" className="h-8 w-8" />
        <span>
          Head<span className="text-muted-foreground">lines</span>
        </span>
      </a>
    </header>
  );
};

export default SiteHeader;
