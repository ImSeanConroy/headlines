import React from "react";
import { IoClose, IoArrowBack } from "react-icons/io5";
import type { SettingsView } from "../types";

interface ModalHeaderProps {
    view: SettingsView;
    title: string;
    onBack: () => void;
    onClose: () => void;
}

const ModalHeader: React.FC<ModalHeaderProps> = ({
    view,
    title,
    onBack,
    onClose,
}) => (
    <div className="mb-6 flex items-start justify-between">
        <div className="flex items-start gap-3">
            {view !== "settings" && (
                <button
                    onClick={onBack}
                    className="rounded-lg p-1 hover:bg-zinc-100 dark:hover:bg-zinc-800 cursor-pointer"
                >
                    <IoArrowBack className="text-xl text-zinc-500 dark:text-zinc-400" />
                </button>
            )}

            <div>
                <h2 className="text-xl font-semibold text-zinc-900 dark:text-white">
                    {title}
                </h2>

                {view === "settings" && (
                    <p className="mt-1 text-sm text-zinc-500 dark:text-zinc-400">
                        Manage your privacy preferences and access help,
                        support, and legal information.
                    </p>
                )}
            </div>
        </div>

        <button
            onClick={onClose}
            className="rounded-lg p-1 hover:bg-zinc-100 dark:hover:bg-zinc-800 cursor-pointer"
        >
            <IoClose className="text-2xl text-zinc-500 dark:text-zinc-400" />
        </button>
    </div>
);

export default ModalHeader;
