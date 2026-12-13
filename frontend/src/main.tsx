import "./index.css";

import { StrictMode } from "react";
import { createRoot } from "react-dom/client";
import { QueryClient, QueryClientProvider } from '@tanstack/react-query'

import App from "./App.tsx";
import { ThemeProvider } from "./components/context/theme-provider.tsx";
import { CookieProvider } from "./components/context/cookie-provider.tsx";
import CookieConsentBanner from "./components/generic/cookie-consent-banner.tsx";

const queryClient = new QueryClient()

createRoot(document.getElementById("root")!).render(
  <StrictMode>
    <CookieProvider>
      <ThemeProvider defaultTheme="dark" storageKey="headlines-theme">
        <QueryClientProvider client={queryClient}>
          <App />
        </QueryClientProvider>
        <CookieConsentBanner />
      </ThemeProvider>
    </CookieProvider>
  </StrictMode>
);
