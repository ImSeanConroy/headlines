import type { ReactNode } from "react";

const SectionHeading = ({ children }: { children: ReactNode }) => (
    <h3 className="mb-2.5 text-xs font-medium tracking-wide text-muted-foreground uppercase">
        {children}
    </h3>
);

export default SectionHeading;
