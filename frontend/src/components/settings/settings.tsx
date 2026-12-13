import React, { useState } from "react";
import { Settings2 } from "lucide-react";
import ModalHeader from "./modal-header";
import SettingsMainView from "./settings-main-view";
import FaqList from "./faq-list";
import StaticPage from "./static-page";
import { titles, staticPages } from "../data/legal";
import type { SettingsView } from "../../types";
import { useCookieConsent } from "../context/cookie-provider";
import { Button } from "../ui/button";
import { Dialog, DialogContent, DialogTrigger } from "../ui/dialog";

const Settings: React.FC = () => {
    const { consent, accept, deny } = useCookieConsent();
    const [isOpen, setIsOpen] = useState<boolean>(false);
    const [view, setView] = useState<SettingsView>("settings");
    const [openFaq, setOpenFaq] = useState<number | null>(0);

    // Reset to the main view whenever the dialog closes (Esc, overlay click or close button).
    const handleOpenChange = (open: boolean) => {
        setIsOpen(open);
        if (!open) {
            setView("settings");
            setOpenFaq(0);
        }
    };

    const toggleFaq = (index: number) => {
        setOpenFaq(openFaq === index ? null : index);
    };

    const staticPageContent = staticPages[view];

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

            <DialogContent className="max-h-[85svh] sm:max-w-xl">
                <ModalHeader
                    view={view}
                    title={titles[view]}
                    onBack={() => setView("settings")}
                />

                {/* Only the body scrolls so the header (back/close) stays reachable */}
                <div className="min-h-0 flex-1 overflow-y-auto px-5 pb-5 sm:px-6 sm:pb-6">
                    {view === "settings" && (
                        <SettingsMainView
                            analyticsCookies={analyticsCookies}
                            onAnalyticsChange={onAnalyticsChange}
                            onNavigate={setView}
                        />
                    )}

                    {view === "faq" && (
                        <FaqList openFaq={openFaq} onToggle={toggleFaq} />
                    )}

                    {staticPageContent && (
                        <StaticPage content={staticPageContent} />
                    )}
                </div>
            </DialogContent>
        </Dialog>
    );
};

export default Settings;
