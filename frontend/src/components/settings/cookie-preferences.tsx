import React from "react";
import { Badge } from "../ui/badge";
import { Switch } from "../ui/switch";
import SectionHeading from "./section-heading";

interface CookiePreferencesProps {
    analyticsCookies: boolean;
    onAnalyticsChange: (checked: boolean) => void;
}

const CookiePreferences: React.FC<CookiePreferencesProps> = ({
    analyticsCookies,
    onAnalyticsChange,
}) => (
    <section className="mb-6">
        <SectionHeading>Cookie preferences</SectionHeading>

        <div className="divide-y rounded-xl border">
            {/* Functional */}
            <div className="flex items-start justify-between gap-4 p-4">
                <div className="flex flex-col gap-1">
                    <div className="flex items-center gap-2">
                        <label htmlFor="functional-cookies" className="text-sm font-medium">
                            Functional cookies
                        </label>
                        <Badge variant="secondary">Required</Badge>
                    </div>
                    <p className="text-sm text-muted-foreground">
                        Needed for core functionality such as security and
                        remembering your preferences. Always enabled.
                    </p>
                </div>

                <Switch id="functional-cookies" checked disabled className="mt-0.5" />
            </div>

            {/* Analytics */}
            <div className="flex items-start justify-between gap-4 p-4">
                <div className="flex flex-col gap-1">
                    <label htmlFor="analytics-cookies" className="text-sm font-medium">
                        Analytics cookies
                    </label>
                    <p className="text-sm text-muted-foreground">
                        Help us improve the app by collecting anonymous usage
                        information. No personally identifiable information is
                        collected.
                    </p>
                </div>

                <Switch
                    id="analytics-cookies"
                    checked={analyticsCookies}
                    onCheckedChange={onAnalyticsChange}
                    className="mt-0.5"
                />
            </div>
        </div>
    </section>
);

export default CookiePreferences;
