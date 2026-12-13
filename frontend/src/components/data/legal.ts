import type { SettingsView } from "../../types";

export interface LegalLink {
    label: string;
    view: SettingsView;
}

export const links: LegalLink[] = [
    { label: "Privacy Policy", view: "privacy" },
    { label: "Terms of Service", view: "terms" },
    { label: "Support", view: "support" },
    { label: "Contact", view: "contact" },
];

export const titles: Record<SettingsView, string> = {
    settings: "Preferences",
    privacy: "Privacy Policy",
    terms: "Terms of Service",
    support: "Support",
    contact: "Contact",
    faq: "Frequently Asked Questions",
};

export interface StaticPageContent {
    heading?: string;
    paragraphs: string[];
}

export const staticPages: Partial<Record<SettingsView, StaticPageContent>> = {
    privacy: {
        heading: "Privacy Policy",
        paragraphs: [
            "This is an example privacy policy provided for demonstration purposes only and should be reviewed and adapted to reflect the specific requirements of the application before being used as a final policy.",
            "We respect your privacy and aim to minimise the information we collect. This application does not require personal accounts and does not collect personal information to personalise your news experience.",
            "We may use Google Analytics to understand general usage patterns, measure application performance, and improve the overall user experience. This may include anonymous or aggregated information such as page views, device type, browser information, and general usage activity.",
            "We do not sell personal information, create user profiles, or use collected information to deliver personalised news recommendations.",
            "You may manage or disable analytics tracking through your browser settings or available privacy controls. For more information about how Google handles data, please refer to Google's privacy policies.",
        ],
    },
    terms: {
        heading: "Terms of Service",
        paragraphs: [
            "This is an example terms of service document provided for demonstration purposes only. The final terms should be reviewed and adapted before being used for a production application.",
            "By using this application, you agree to use the service responsibly and in accordance with applicable laws.",
            "This application provides daily summaries of major global news events for informational purposes. The summaries are designed to provide a concise overview of important developments but should not be considered a replacement for original reporting or professional advice.",
            "News information can change quickly as events develop. While we aim to provide accurate and useful summaries, we cannot guarantee that all information will always be complete, current, or error-free.",
            "Users must not attempt to disrupt the service, gain unauthorised access, misuse application features, or interfere with the availability or security of the platform.",
            "We may update these terms periodically to reflect changes to the application or applicable requirements.",
        ],
    },
    support: {
        paragraphs: [
            "If you need help using the application, please review our frequently asked questions or contact our support team for assistance.",
            "Support can help with account questions, technical issues, privacy requests, and general feedback about the service.",
            "We aim to respond to support requests within 1-2 business days. Response times may vary depending on the complexity of the request.",
            "When contacting support, please include details about the issue, your device, and any relevant information that may help us resolve your request faster.",
        ],
    },
    contact: {
        paragraphs: [
            "For questions, feedback, privacy requests, or technical assistance, please contact our support team.",
            "Email: support@example.com",
            "We welcome feedback that helps improve the daily news experience, including suggestions about summaries, usability, and features.",
            "When contacting us, please avoid sharing sensitive personal information unless it is required to resolve your request.",
        ],
    },
};
