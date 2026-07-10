import React from "react";
import type { StaticPageContent } from "../data/legal";

interface StaticPageProps {
    content: StaticPageContent;
}

const StaticPage: React.FC<StaticPageProps> = ({ content }) => (
    <div className="space-y-4 text-sm text-zinc-500 dark:text-zinc-400">
        {content.heading && (
            <h3 className="font-medium text-zinc-900 dark:text-white">
                {content.heading}
            </h3>
        )}

        {content.paragraphs.map((paragraph, index) => (
            <p key={index}>{paragraph}</p>
        ))}
    </div>
);

export default StaticPage;
