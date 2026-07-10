import React from "react";
import Checkbox from "../generic/checkbox";

interface CookiePreferencesProps {
    analyticsCookies: boolean;
    onAnalyticsChange: (checked: boolean) => void;
}

const CookiePreferences: React.FC<CookiePreferencesProps> = ({
    analyticsCookies,
    onAnalyticsChange,
}) => (
    <section className="mb-8">
        <h3 className="mb-2 text-sm font-semibold uppercase tracking-wide text-zinc-500 dark:text-zinc-400">
            Cookie Preferences
        </h3>

        <p className="mb-4 text-sm text-zinc-500 dark:text-zinc-400">
            Manage how cookies are used to provide and improve your
            experience.
        </p>

        <div className="space-y-3">
            {/* Functional */}
            <div className="flex items-start justify-between rounded-xl border border-zinc-200 p-4 dark:border-zinc-700">
                <div className="pr-4">
                    <div className="flex items-center gap-2">
                        <h4 className="font-medium text-zinc-900 dark:text-white">
                            Functional Cookies
                        </h4>

                        <span className="rounded-full bg-zinc-100 px-2 py-0.5 text-xs font-medium text-zinc-600 dark:bg-zinc-800 dark:text-zinc-400">
                            Required
                        </span>
                    </div>

                    <p className="mt-1 text-sm text-zinc-500 dark:text-zinc-400">
                        Required for core functionality such as signing in,
                        security, and remembering your preferences. These
                        cookies are always enabled.
                    </p>
                </div>

                <Checkbox checked disabled />
            </div>

            {/* Analytics */}
            <div className="flex items-start justify-between rounded-xl border border-zinc-200 p-4 dark:border-zinc-700">
                <div className="pr-4">
                    <h4 className="font-medium text-zinc-900 dark:text-white">
                        Analytics Cookies
                    </h4>

                    <p className="mt-1 text-sm text-zinc-500 dark:text-zinc-400">
                        Help us improve the app by collecting anonymous usage
                        information. No personally identifiable information is
                        collected.
                    </p>
                </div>

                <Checkbox checked={analyticsCookies} onChange={onAnalyticsChange} />
            </div>
        </div>
    </section>
);

export default CookiePreferences;
