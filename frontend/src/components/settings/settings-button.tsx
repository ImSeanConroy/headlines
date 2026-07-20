import React from "react";
import { IoSettingsOutline } from "react-icons/io5";

interface SettingsButtonProps {
    onClick: () => void;
}

const SettingsButton: React.FC<SettingsButtonProps> = ({ onClick }) => (
    <button
        onClick={onClick}
        aria-label="Open preferences"
        className="rounded-lg border border-zinc-200 bg-zinc-50 p-2 hover:bg-zinc-200 dark:border-zinc-700 dark:bg-zinc-800/50 dark:hover:bg-zinc-700 cursor-pointer"
    >
        <IoSettingsOutline className="text-xl text-zinc-500 dark:text-zinc-400" />
    </button>
);

export default SettingsButton;
