import React, { useState } from "react";
import { Settings2, X } from "lucide-react";

import { Button } from "@/components/ui/button";
import {
    Dialog,
    DialogContent,
    DialogTitle,
    DialogDescription,
    DialogTrigger,
    DialogClose,
} from "@/components/ui/dialog";

import { useCookieConsent } from "@/components/context/cookie-provider";
import CookiePreferences from "@/components/settings/cookie-preferences";
import FaqList from "@/components/settings/faq-list";

const Settings: React.FC = () => {
    const { consent, accept, deny } = useCookieConsent();
    const [isOpen, setIsOpen] = useState<boolean>(false);
    const [openFaq, setOpenFaq] = useState<number | null>(null);

    const handleOpenChange = (open: boolean) => {
        setIsOpen(open);
        if (!open) {
            setOpenFaq(null);
        }
    };

    const toggleFaq = (index: number) => {
        setOpenFaq(openFaq === index ? null : index);
    };

    const analyticsCookies = consent === "accepted";
    const onAnalyticsChange = (checked: boolean) => {
        if (checked) {
            accept();
        } else {
            deny();
        }
    };

    return (
        <Dialog open={isOpen} onOpenChange={handleOpenChange}>
            <DialogTrigger asChild>
                <Button
                    variant="outline"
                    aria-label="Open preferences"
                    className="cursor-pointer"
                    size="icon"
                >
                    <Settings2 className="h-3 w-3" />
                </Button>
            </DialogTrigger>

            <DialogContent className="h-[90svh] sm:max-w-xl bg-card">

                <div className="flex items-start justify-between gap-3 p-5 pb-4 sm:p-6 sm:pb-5">
                    <div className="flex min-w-0 items-start gap-2">
                        <div className="flex flex-col gap-1.5">
                            <DialogTitle>Preferences</DialogTitle>
                            <DialogDescription>
                                Manage your privacy preferences and access help, support and legal information.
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

                <div className="min-h-0 flex-1 overflow-y-auto px-5 pb-5 sm:px-6 sm:pb-6">
                    <CookiePreferences analyticsCookies={analyticsCookies} onAnalyticsChange={onAnalyticsChange} />
                    <FaqList openFaq={openFaq} onToggle={toggleFaq} />
                </div>
            </DialogContent>
        </Dialog>
    );
};

export default Settings;
