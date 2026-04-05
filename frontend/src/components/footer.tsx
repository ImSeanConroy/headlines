const footerLinks = [
  "Cookies",
  "Privacy Policy",
  "Terms of Service",
  "FAQ",
  "Contact",
  "Support",
];

interface FooterProps {
  className?: string;
}

const Footer = ({ className = "" }: FooterProps) => (
  <div className={className}>
    {footerLinks.map((text) => (
      <p key={text} className="cursor-pointer hover:underline">
        {text}
      </p>
    ))}
  </div>
);

export default Footer;
