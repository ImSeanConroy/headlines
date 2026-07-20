import React from "react";
import { IoChevronDown } from "react-icons/io5";
import { faqs } from "../data/faqs";

interface FaqListProps {
    openFaq: number | null;
    onToggle: (index: number) => void;
}

const FaqList: React.FC<FaqListProps> = ({ openFaq, onToggle }) => (
    <div className="space-y-3">
        {faqs.map((faq, index) => (
            <div
                key={faq.question}
                className="rounded-xl border border-zinc-200 dark:border-zinc-700"
            >
                <button
                    onClick={() => onToggle(index)}
                    className="flex w-full items-center justify-between p-4 text-left cursor-pointer"
                >
                    <span className="font-medium text-zinc-900 dark:text-white">
                        {faq.question}
                    </span>

                    <IoChevronDown
                        className={`transition dark:text-white ${
                            openFaq === index ? "rotate-180" : ""
                        }`}
                    />
                </button>

                {openFaq === index && (
                    <div className="border-t border-zinc-200 p-4 text-sm text-zinc-500 dark:text-zinc-400 dark:border-zinc-700">
                        {faq.answer}
                    </div>
                )}
            </div>
        ))}
    </div>
);

export default FaqList;
