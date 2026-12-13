import { Cookie } from "lucide-react";

import { Button } from "@/components/ui/button";

import { useCookieConsent } from "@/components/context/cookie-provider";
import { policyPath } from "@/components/data/policies";

const CookieConsentBanner = () => {
  const { accept, deny, bannerVisible } = useCookieConsent();
  if (!bannerVisible) return null;

  return (
    <div
      role="dialog"
      aria-labelledby="cookie-consent-title"
      aria-describedby="cookie-consent-description"
      className="fixed inset-x-4 bottom-2 z-40 flex flex-col gap-4 rounded-xl border bg-card p-5 shadow-lg duration-300 animate-in fade-in-0 slide-in-from-bottom-4 sm:inset-x-auto sm:bottom-10 sm:left-10 sm:max-w-sm"
    >
      <div className="flex items-center gap-2.5">
        <div className="flex h-7 w-7 items-center justify-center rounded-md border bg-muted text-muted-foreground">
          <Cookie className="h-3.5 w-3.5" />
        </div>
        <h2 id="cookie-consent-title" className="text-sm font-medium">
          We value your privacy
        </h2>
      </div>

      <p id="cookie-consent-description" className="text-sm text-muted-foreground">
        We use cookies to improve your experience and understand how the site is
        used. Analytics cookies are optional and don’t affect core functionality.
        Read our{" "}
        <a
          href={policyPath("cookies")}
          className="underline underline-offset-4 transition-colors hover:text-foreground"
        >
          Cookie Policy
        </a>
        .
      </p>

      <div className="flex gap-2">
        <Button type="button" variant="outline" className="flex-1 cursor-pointer" onClick={deny}>
          Decline
        </Button>
        <Button type="button" className="flex-1 cursor-pointer" onClick={accept}>
          Accept
        </Button>
      </div>
    </div>
  );
};

export default CookieConsentBanner;
