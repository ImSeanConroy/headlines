import { useEffect, useState } from "react";
import { Check, Share2 } from "lucide-react";

import { Button } from "@/components/ui/button";

interface ShareButtonProps {
  title: string;
  text: string;
  label?: string;
  className?: string;
}

const COPIED_RESET_MS = 2000;

const ShareButton = ({ title, text, label, className }: ShareButtonProps) => {
  const [copied, setCopied] = useState(false);

  useEffect(() => {
    if (!copied) return;
    const timeout = setTimeout(() => setCopied(false), COPIED_RESET_MS);
    return () => clearTimeout(timeout);
  }, [copied]);

  const handleShare = async () => {
    const url = window.location.origin;

    if (navigator.share) {
      try {
        await navigator.share({ title, text, url });
      } catch {
        // The user dismissed the share sheet; nothing to do.
      }
      return;
    }

    try {
      await navigator.clipboard.writeText(`${text}\n${url}`);
      setCopied(true);
    } catch (error) {
      console.error("Failed to copy share text:", error);
    }
  };

  const Icon = copied ? Check : Share2;
  const accessibleLabel = copied ? "Copied to clipboard" : `Share ${title}`;

  return (
    <Button
      type="button"
      variant="outline"
      className={`cursor-pointer ${className ?? ""}`}
      onClick={handleShare}
      aria-label={accessibleLabel}
      title={accessibleLabel}
    >
      <Icon className={label ? "h-3 w-3" : undefined} />
      {/* {label && (copied ? "Copied" : label)} */}
    </Button>
  );
};

export default ShareButton;
