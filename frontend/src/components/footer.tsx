import { cn } from "@/lib/utils";

import { policyPath } from "@/components/data/policies";

interface FooterProps {
  spaced?: boolean;
  className?: string;
}

const Footer = ({ spaced = false, className }: FooterProps) => {
  const year = new Date().getFullYear();

  return (
    <footer className={className}>
      <div
        className={cn(
          "flex flex-wrap items-center gap-x-5 gap-y-2 pt-2 text-xs text-muted-foreground/60",
          spaced && "justify-between",
        )}
      >
        {!spaced && <p>© {year} Headlines</p>}

        <nav className="flex flex-wrap items-center gap-x-5 gap-y-2">
          <a href={policyPath("terms")} className="hover:text-foreground transition-colors">
            Terms of Use
          </a>

          <a href={policyPath("privacy")} className="hover:text-foreground transition-colors">
            Privacy Policy
          </a>

          <a href={policyPath("cookies")} className="hover:text-foreground transition-colors">
            Cookie Policy
          </a>

          <a
            href="https://github.com/imseanconroy/headlines"
            target="_blank"
            rel="noopener noreferrer"
            className="hover:text-foreground transition-colors"
          >
            GitHub ↗
          </a>
        </nav>

        {spaced && <p>© {year} Headlines</p>}
      </div>
    </footer>
  );
};

export default Footer;
