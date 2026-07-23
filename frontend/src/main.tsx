import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import "./index.css";
import App from "./App.tsx";
import { ThemeProvider } from "./components/context/theme-provider.tsx";
import { CookieProvider } from "./components/context/cookie-provider.tsx";
import CookieConsentBanner from "./components/generic/cookie-consent-banner.tsx";

createRoot(document.getElementById("root")!).render(
  <StrictMode>
    <CookieProvider>
      <ThemeProvider defaultTheme="light" storageKey="headlines-theme">
        <App />
        <CookieConsentBanner />
      </ThemeProvider>
    </CookieProvider>
  </StrictMode>
);
