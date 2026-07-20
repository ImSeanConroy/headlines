import React from "react";
import { IoChevronForward } from "react-icons/io5";
import { links } from "../data/legal";
import type { SettingsView } from "../types";

interface LegalLinksProps {
    onNavigate: (view: SettingsView) => void;
}

const LegalLinks: React.FC<LegalLinksProps> = ({ onNavigate }) => (
    <>
        {/* FAQ */}
        <section className="mb-6">
            <button
                onClick={() => onNavigate("faq")}
                className="flex w-full items-center justify-between rounded-xl border border-zinc-200 p-4 transition hover:bg-zinc-50 dark:border-zinc-700 dark:hover:bg-zinc-800 cursor-pointer"
            >
                <div className="text-left">
                    <p className="font-medium text-zinc-900 dark:text-white">
                        Frequently Asked Questions
                    </p>
                    <p className="text-sm text-zinc-500 dark:text-zinc-400">
                        Find answers to common questions.
                    </p>
                </div>

                <IoChevronForward className="text-zinc-500 dark:text-zinc-400" />
            </button>
        </section>

        {/* Links */}
        <section>
            <h3 className="mb-3 text-sm font-semibold uppercase tracking-wide text-zinc-500 dark:text-zinc-400">
                Legal & Support
            </h3>

            <div className="overflow-hidden rounded-xl border border-zinc-200 dark:border-zinc-700">
                {links.map((link, index) => (
                    <button
                        key={link.label}
                        onClick={() => onNavigate(link.view)}
                        className={`flex w-full items-center justify-between p-4 text-left transition hover:bg-zinc-50 dark:hover:bg-zinc-800 cursor-pointer ${
                            index !== links.length - 1
                                ? "border-b border-zinc-200 dark:border-zinc-700"
                                : ""
                        }`}
                    >
                        <span className="text-zinc-800 dark:text-zinc-200">
                            {link.label}
                        </span>

                        <IoChevronForward className="text-zinc-500 dark:text-zinc-400" />
                    </button>
                ))}
            </div>
        </section>
    </>
);

export default LegalLinks;
