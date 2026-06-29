import React from "react";
import { IoSettingsOutline } from "react-icons/io5";

const Settings: React.FC = () => {
    return (
        <button
            aria-label=""
            className="px-2 py-2 rounded-lg cursor-pointer text-sm hover:bg-zinc-200 border border-zinc-200 dark:border-zinc-700 dark:hover:bg-zinc-700 text-white bg-zinc-50 dark:bg-zinc-800/50"
        >
            <IoSettingsOutline className="text-zinc-500 dark:text-zinc-400 text-xl" />
        </button>
    );
};

export default Settings;
