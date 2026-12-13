import React from "react";
import { ChevronRight, CircleHelp } from "lucide-react";
import { links } from "../data/legal";
import type { SettingsView } from "../../types";
import SectionHeading from "./section-heading";

interface LegalLinksProps {
    onNavigate: (view: SettingsView) => void;
}

const rowClassName =
    "flex w-full cursor-pointer items-center justify-between gap-3 p-4 text-left transition-colors hover:bg-accent/50 focus-visible:bg-accent/50 focus-visible:outline-none";

const LegalLinks: React.FC<LegalLinksProps> = ({ onNavigate }) => (
    <>
        {/* FAQ */}
        <section className="mb-6">
            <SectionHeading>Help</SectionHeading>
            <div className="overflow-hidden rounded-xl border">
                <button type="button" onClick={() => onNavigate("faq")} className={rowClassName}>
                    <div className="flex items-center gap-3">
                        <div className="flex h-8 w-8 shrink-0 items-center justify-center rounded-md border bg-muted text-muted-foreground">
                            <CircleHelp className="h-4 w-4" />
                        </div>
                        <div className="flex flex-col gap-0.5">
                            <span className="text-sm font-medium">Frequently asked questions</span>
                            <span className="text-sm text-muted-foreground">
                                Find answers to common questions.
                            </span>
                        </div>
                    </div>
                    <ChevronRight className="h-4 w-4 shrink-0 text-muted-foreground" />
                </button>
            </div>
        </section>

        {/* Links */}
        <section>
            <SectionHeading>Legal &amp; support</SectionHeading>
            <div className="divide-y overflow-hidden rounded-xl border">
                {links.map((link) => (
                    <button
                        key={link.label}
                        type="button"
                        onClick={() => onNavigate(link.view)}
                        className={rowClassName}
                    >
                        <span className="text-sm">{link.label}</span>
                        <ChevronRight className="h-4 w-4 shrink-0 text-muted-foreground" />
                    </button>
                ))}
            </div>
        </section>
    </>
);

export default LegalLinks;
