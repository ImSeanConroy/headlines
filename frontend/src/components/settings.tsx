import React, { useState } from "react";
import {
    IoSettingsOutline,
    IoClose,
    IoChevronForward,
} from "react-icons/io5";
import Checkbox from "./checkbox";

const links = [
    { label: "Privacy Policy", href: "/privacy" },
    { label: "Terms of Service", href: "/terms" },
    { label: "Support", href: "/support" },
    { label: "Contact", href: "/contact" },
];

const Settings: React.FC = () => {
    const [isOpen, setIsOpen] = useState(false);
    const [analyticsCookies, setAnalyticsCookies] = useState(false);

    return (
        <>
            <button
                onClick={() => setIsOpen(true)}
                aria-label="Open preferences"
                className="rounded-lg border border-zinc-200 bg-zinc-50 p-2 transition hover:bg-zinc-200 dark:border-zinc-700 dark:bg-zinc-800/50 dark:hover:bg-zinc-700"
            >
                <IoSettingsOutline className="text-xl text-zinc-500 dark:text-zinc-400" />
            </button>

            {isOpen && (
                <div
                    className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4"
                    onClick={() => setIsOpen(false)}
                >
                    <div
                        onClick={(e) => e.stopPropagation()}
                        className="
                            w-full max-w-xl
                            max-h-[90vh]
                            overflow-y-auto
                            rounded-2xl
                            bg-white
                            p-6
                            shadow-2xl
                            dark:bg-zinc-900
                            hide-scrollbar
                        "
                    >
                        {/* Header */}
                        <div className="mb-6 flex items-start justify-between">
                            <div>
                                <h2 className="text-xl font-semibold text-zinc-900 dark:text-white">
                                    Preferences
                                </h2>
                                <p className="mt-1 text-sm text-zinc-500">
                                    Manage your privacy preferences and access
                                    help, support, and legal information.
                                </p>
                            </div>

                            <button
                                onClick={() => setIsOpen(false)}
                                aria-label="Close"
                                className="rounded-lg p-1 hover:bg-zinc-100 dark:hover:bg-zinc-800"
                            >
                                <IoClose className="text-2xl text-zinc-500" />
                            </button>
                        </div>

                        {/* Cookie Preferences */}
                        <section className="mb-8">
                            <h3 className="mb-2 text-sm font-semibold uppercase tracking-wide text-zinc-500">
                                Cookie Preferences
                            </h3>

                            <p className="mb-4 text-sm text-zinc-500">
                                Manage how cookies are used to provide and
                                improve your experience.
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

                                        <p className="mt-1 text-sm text-zinc-500">
                                            Required for core functionality such
                                            as signing in, security, and
                                            remembering your preferences. These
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

                                        <p className="mt-1 text-sm text-zinc-500">
                                            Help us improve the app by
                                            collecting anonymous usage
                                            information. No personally
                                            identifiable information is
                                            collected.
                                        </p>
                                    </div>

                                    <Checkbox
                                        checked={analyticsCookies}
                                        onChange={setAnalyticsCookies}
                                    />
                                </div>
                            </div>
                        </section>

                        {/* FAQ */}
                        <section className="mb-6">
                            <button
                                className="flex w-full items-center justify-between rounded-xl border border-zinc-200 p-4 transition hover:bg-zinc-50 dark:border-zinc-700 dark:hover:bg-zinc-800"
                                onClick={() => {
                                    // navigate("/faq")
                                }}
                            >
                                <div className="text-left">
                                    <p className="font-medium text-zinc-900 dark:text-white">
                                        Frequently Asked Questions
                                    </p>
                                    <p className="text-sm text-zinc-500">
                                        Find answers to common questions.
                                    </p>
                                </div>

                                <IoChevronForward className="text-zinc-500" />
                            </button>
                        </section>

                        {/* Links */}
                        <section>
                            <h3 className="mb-3 text-sm font-semibold uppercase tracking-wide text-zinc-500">
                                Legal & Support
                            </h3>

                            <div className="overflow-hidden rounded-xl border border-zinc-200 dark:border-zinc-700">
                                {links.map((link, index) => (
                                    <a
                                        key={link.label}
                                        href={link.href}
                                        className={`flex items-center justify-between p-4 transition hover:bg-zinc-50 dark:hover:bg-zinc-800 ${index !== links.length - 1
                                                ? "border-b border-zinc-200 dark:border-zinc-700"
                                                : ""
                                            }`}
                                    >
                                        <span className="text-zinc-800 dark:text-zinc-200">
                                            {link.label}
                                        </span>

                                        <IoChevronForward className="text-zinc-500" />
                                    </a>
                                ))}
                            </div>
                        </section>
                    </div>
                </div>
            )}
        </>
    );
};

export default Settings;