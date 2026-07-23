import React, { useState } from "react";
import SettingsButton from "./settings-button";
import ModalHeader from "./modal-header";
import SettingsMainView from "./settings-main-view";
import FaqList from "./faq-list";
import StaticPage from "./static-page";
import { titles, staticPages } from "../data/legal";
import type { SettingsView } from "../types";
import { useCookieConsent } from "../context/cookie-provider";

const Settings: React.FC = () => {
    const { consent, accept, deny } = useCookieConsent();
    const [isOpen, setIsOpen] = useState<boolean>(false);
    const [view, setView] = useState<SettingsView>("settings");
    const [openFaq, setOpenFaq] = useState<number>(0);

    const closeModal = () => {
        setIsOpen(false);
        setView("settings");
        setOpenFaq(0);
    };

    const toggleFaq = (index: number) => {
        setOpenFaq(openFaq === index ? 0 : index);
    };

    const staticPageContent = staticPages[view];

    const analyticsCookies = consent === "accepted";
    const onAnalyticsChange = (checked: boolean) => {
        if (checked) {
            accept();
        } else {
            deny();
        }
    }

    return (
        <>
            <SettingsButton onClick={() => setIsOpen(true)} />
            {isOpen && (
                <div
                    className="fixed inset-0 z-50 flex items-center justify-center bg-black/50 p-4"
                    onClick={closeModal}
                >
                    <div
                        onClick={(e) => e.stopPropagation()}
                        className="w-full max-w-xl max-h-[90vh] overflow-y-auto rounded-2xl bg-white p-6 shadow-2xl dark:bg-zinc-900 hide-scrollbar"
                    >
                        <ModalHeader
                            view={view}
                            title={titles[view]}
                            onBack={() => setView("settings")}
                            onClose={closeModal}
                        />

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
                </div>
            )}
        </>
    );
};

export default Settings;
