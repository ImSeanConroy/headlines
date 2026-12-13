import React from "react";
import { ChevronDown } from "lucide-react";

import { cn } from "@/lib/utils";
import { faqs } from "@/components/data/faqs";

interface FaqListProps {
    openFaq: number | null;
    onToggle: (index: number) => void;
}

const FaqList: React.FC<FaqListProps> = ({ openFaq, onToggle }) => (
    <section className="mb-6">
        <h3 className="mb-2.5 text-xs font-medium tracking-wide text-muted-foreground uppercase">
            Frequently asked questions
        </h3>
        <div className="divide-y overflow-hidden rounded-xl border">
            {faqs.map((faq, index) => {
                const isOpen = openFaq === index;
                const answerId = `faq-answer-${index}`;

                return (
                    <div key={faq.question}>
                        <button
                            type="button"
                            onClick={() => onToggle(index)}
                            aria-expanded={isOpen}
                            aria-controls={answerId}
                            className="flex w-full cursor-pointer items-center justify-between gap-3 p-4 text-left text-sm font-medium transition-colors hover:bg-accent/50 focus-visible:bg-accent/50 focus-visible:outline-none"
                        >
                            {faq.question}
                            <ChevronDown
                                className={cn(
                                    "h-4 w-4 shrink-0 text-muted-foreground transition-transform duration-200",
                                    isOpen && "rotate-180",
                                )}
                            />
                        </button>

                        {isOpen && (
                            <p id={answerId} className="px-4 pb-4 text-sm text-muted-foreground">
                                {faq.answer}
                            </p>
                        )}
                    </div>
                );
            })}
        </div>
    </section>
);

export default FaqList;
