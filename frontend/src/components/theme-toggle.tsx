import React from "react";
import { IoSunnyOutline, IoMoonOutline } from "react-icons/io5";
import { useTheme } from "./theme-provider";

const ThemeToggle: React.FC = () => {
  const { theme, setTheme } = useTheme();

  const handleToggler = () => {
    setTheme(theme === "dark" ? "light" : "dark");
  };

  return (
    <div
      className="absolute right-0 bg-white dark:bg-zinc-900 p-4 rounded-bl-2xl z-100"
      aria-label="Theme toggle"
    >
      <button
        onClick={handleToggler}
        aria-label="Toggle light and dark mode"
        className="px-3 py-3 rounded-xl cursor-pointer text-sm disabled:opacity-50 bg-zinc-800 hover:bg-zinc-600 dark:bg-zinc-800 text-white"
      >
        {theme == "light" ? (
          <IoMoonOutline className="text-white text-2xl pb-0.5 pl-0.5" />
        ) : (
          <IoSunnyOutline className="text-white text-2xl pb-0.5 pl-0.5" />
        )}
      </button>
    </div>
  );
};

export default ThemeToggle;
