import React from "react";
import { IoSunnyOutline, IoMoonOutline } from "react-icons/io5";
import { useTheme } from "./theme-provider";

const ThemeToggle: React.FC = () => {
  const { theme, setTheme } = useTheme();

  const handleToggler = () => {
    setTheme(theme === "dark" ? "light" : "dark");
  };

  return (
    <button
      onClick={handleToggler}
      aria-label="Toggle light and dark mode"
      className="px-2 py-2 rounded-xl cursor-pointer text-sm disabled:opacity-50 bg-zinc-100 hover:bg-zinc-200 dark:bg-zinc-800 dark:hover:bg-zinc-700 text-white"
    >
      {theme == "light" ? (
        <IoMoonOutline className="text-zinc-500 text-xl" />
      ) : (
        <IoSunnyOutline className="text-white text-xl" />
      )}
    </button>
  );
};

export default ThemeToggle;
