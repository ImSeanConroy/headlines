import { createContext, useContext, useState, useEffect } from "react";
import type { ReactNode } from "react";

type CookieConsent = "accepted" | "denied" | "unset";

type ThemeProviderProps = {
  children: ReactNode;
  storageKey?: string;
}

interface CookieProviderState {
  consent: CookieConsent;
  bannerVisible: boolean;
  accept: () => void;
  deny: () => void;
}

const CookieProviderContext = createContext<CookieProviderState | undefined>(undefined);

export const CookieProvider = ({
  children,
  storageKey = "headline_cookie_consent_ga4",
}: ThemeProviderProps) => {
  const [consent, setConsent] = useState<CookieConsent>(() => {
    if (typeof window === "undefined") return "unset";
    const value = localStorage.getItem(storageKey);
    if (value === "true") return "accepted";
    if (value === "false") return "denied";
    return "unset";
  });
  const [bannerVisible, setBannerVisible] = useState(consent === "unset");

  useEffect(() => {
    if (consent === "accepted") {
      localStorage.setItem(storageKey, "true");
    } else if (consent === "denied") {
      localStorage.setItem(storageKey, "false");
    }
    setBannerVisible(consent === "unset");
  }, [consent]);

  const accept = () => setConsent("accepted");
  const deny = () => setConsent("denied");

  const value = { consent, accept, deny, bannerVisible }

  return (
    <CookieProviderContext.Provider value={value}>
      {children}
    </CookieProviderContext.Provider>
  );
}

export const useCookieConsent = () => {
  const context = useContext(CookieProviderContext);

  if (context == undefined) {
    throw new Error("useCookieConsent must be used within an CookieProvider");
  }

  return context;
};
