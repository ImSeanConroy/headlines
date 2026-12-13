import React from "react";
import type { StaticPageContent } from "../data/legal";

interface StaticPageProps {
    content: StaticPageContent;
}

const StaticPage: React.FC<StaticPageProps> = ({ content }) => (
    <div className="flex flex-col gap-4 text-sm leading-relaxed text-muted-foreground">
        {content.heading && (
            <h3 className="font-medium text-foreground">{content.heading}</h3>
        )}

        {content.paragraphs.map((paragraph, index) => (
            <p key={index}>{paragraph}</p>
        ))}
    </div>
);

export default StaticPage;
