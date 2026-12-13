import React from "react";
import { Sun, Moon } from "lucide-react";

import { Button } from "@/components/ui/button";

import { useTheme } from "@/components/context/theme-provider";

const ThemeToggle: React.FC = () => {
  const { theme, setTheme } = useTheme();

  const handleToggler = () => {
    setTheme(theme === "dark" ? "light" : "dark");
  };

  return (
    <Button onClick={handleToggler} className="cursor-pointer" size="icon"
      variant="outline">
      {theme == "light" ? (
        <Moon className="h-3 w-3" />
      ) : (
        <Sun className="h-3 w-3" />
      )}
    </Button>
  );
};

export default ThemeToggle;
