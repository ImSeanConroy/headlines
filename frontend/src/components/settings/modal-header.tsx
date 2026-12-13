import React from "react";
import { ArrowLeft, X } from "lucide-react";
import type { SettingsView } from "../../types";
import { Button } from "../ui/button";
import { DialogClose, DialogDescription, DialogTitle } from "../ui/dialog";

interface ModalHeaderProps {
    view: SettingsView;
    title: string;
    onBack: () => void;
}

const ModalHeader: React.FC<ModalHeaderProps> = ({ view, title, onBack }) => {
    const isMainView = view === "settings";

    return (
        <div className="flex items-start justify-between gap-3 p-5 pb-4 sm:p-6 sm:pb-5">
            <div className="flex min-w-0 items-start gap-2">
                {!isMainView && (
                    <Button
                        type="button"
                        variant="ghost"
                        size="icon-sm"
                        className="-ml-2 cursor-pointer text-muted-foreground"
                        onClick={onBack}
                        aria-label="Back to preferences"
                    >
                        <ArrowLeft />
                    </Button>
                )}

                <div className={isMainView ? "flex flex-col gap-1.5" : "flex min-h-8 items-center"}>
                    <DialogTitle>{title}</DialogTitle>
                    {/* Radix expects a description; keep it visually hidden on sub-pages */}
                    <DialogDescription className={isMainView ? undefined : "sr-only"}>
                        {isMainView
                            ? "Manage your privacy preferences and access help, support and legal information."
                            : `${title} for Headlines.`}
                    </DialogDescription>
                </div>
            </div>

            <DialogClose asChild>
                <Button
                    type="button"
                    variant="ghost"
                    size="icon-sm"
                    className="-mr-2 -mt-1 cursor-pointer text-muted-foreground"
                    aria-label="Close"
                >
                    <X />
                </Button>
            </DialogClose>
        </div>
    );
};

export default ModalHeader;
