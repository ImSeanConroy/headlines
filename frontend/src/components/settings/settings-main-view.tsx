import React from "react";
import CookiePreferences from "./cookie-preferences";
import LegalLinks from "./legal-links";
import type { SettingsView } from "../../types";

interface SettingsMainViewProps {
    analyticsCookies: boolean;
    onAnalyticsChange: (checked: boolean) => void;
    onNavigate: (view: SettingsView) => void;
}

const SettingsMainView: React.FC<SettingsMainViewProps> = ({
    analyticsCookies,
    onAnalyticsChange,
    onNavigate,
}) => (
    <>
        <CookiePreferences
            analyticsCookies={analyticsCookies}
            onAnalyticsChange={onAnalyticsChange}
        />
        <LegalLinks onNavigate={onNavigate} />
    </>
);

export default SettingsMainView;
