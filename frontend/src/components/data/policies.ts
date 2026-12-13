// Content for the standalone policy pages, rendered by `pages/policy-page.tsx`
// at `/policies/:slug`. Add a new entry here to publish another policy page.

export type PolicySlug = "privacy" | "terms" | "cookies";

export interface PolicySection {
    heading?: string;
    paragraphs: string[];
}

export interface Policy {
    title: string;
    lastUpdated: string;
    sections: PolicySection[];
}

export const policyPath = (slug: PolicySlug) => `/policies/${slug}`;

export const isPolicySlug = (value: string | undefined): value is PolicySlug =>
    value !== undefined && Object.prototype.hasOwnProperty.call(policies, value);

export const policies: Record<PolicySlug, Policy> = {
    privacy: {
        title: "Privacy Policy",
        lastUpdated: "13 December 2026",
        sections: [
            {
                paragraphs: [
                    "This is an example privacy policy provided for demonstration purposes only and should be reviewed and adapted to reflect the specific requirements of the application before being used as a final policy.",
                ],
            },
            {
                heading: "Information we collect",
                paragraphs: [
                    "We respect your privacy and aim to minimise the information we collect. This application does not require personal accounts and does not collect personal information to personalise your news experience.",
                    "We may use Google Analytics to understand general usage patterns, measure application performance, and improve the overall user experience. This may include anonymous or aggregated information such as page views, device type, browser information, and general usage activity.",
                ],
            },
            {
                heading: "How we use information",
                paragraphs: [
                    "We do not sell personal information, create user profiles, or use collected information to deliver personalised news recommendations.",
                ],
            },
            {
                heading: "Your choices",
                paragraphs: [
                    "You may manage or disable analytics tracking at any time from the preferences menu, through your browser settings, or with other available privacy controls. For more information about how Google handles data, please refer to Google's privacy policies.",
                ],
            },
        ],
    },
    terms: {
        title: "Terms of Service",
        lastUpdated: "13 December 2026",
        sections: [
            {
                paragraphs: [
                    "This is an example terms of service document provided for demonstration purposes only. The final terms should be reviewed and adapted before being used for a production application.",
                    "By using this application, you agree to use the service responsibly and in accordance with applicable laws.",
                ],
            },
            {
                heading: "About the service",
                paragraphs: [
                    "This application provides daily summaries of major global news events for informational purposes. The summaries are designed to provide a concise overview of important developments but should not be considered a replacement for original reporting or professional advice.",
                    "News information can change quickly as events develop. While we aim to provide accurate and useful summaries, we cannot guarantee that all information will always be complete, current, or error-free.",
                ],
            },
            {
                heading: "Acceptable use",
                paragraphs: [
                    "Users must not attempt to disrupt the service, gain unauthorised access, misuse application features, or interfere with the availability or security of the platform.",
                ],
            },
            {
                heading: "Changes to these terms",
                paragraphs: [
                    "We may update these terms periodically to reflect changes to the application or applicable requirements.",
                ],
            },
        ],
    },
    cookies: {
        title: "Cookie Policy",
        lastUpdated: "13 December 2026",
        sections: [
            {
                paragraphs: [
                    "This is an example cookie policy provided for demonstration purposes only and should be reviewed and adapted before being used as a final policy.",
                    "This policy explains how Headlines uses cookies and similar technologies, such as your browser's local storage, and the choices you have.",
                ],
            },
            {
                heading: "What are cookies?",
                paragraphs: [
                    "Cookies are small text files placed on your device when you visit a website. Similar technologies, such as local storage, let a site remember information between visits. We refer to all of these as \"cookies\" in this policy.",
                ],
            },
            {
                heading: "Functional cookies",
                paragraphs: [
                    "These are required for the site to work and are always enabled. We use them to remember your theme preference (light or dark) and your cookie consent choice, so we don't ask you again on every visit.",
                    "Functional cookies are stored only on your device and are not used to identify you.",
                ],
            },
            {
                heading: "Analytics cookies",
                paragraphs: [
                    "With your consent, we use Google Analytics to understand how the site is used, such as which pages are visited and what type of device is used. This helps us improve the experience.",
                    "Analytics cookies are only set if you choose Accept in the cookie banner or turn on analytics in the preferences menu. They are set by Google and may include identifiers such as _ga and _ga_<ID>, which typically expire after up to two years.",
                ],
            },
            {
                heading: "Managing your choices",
                paragraphs: [
                    "You can change your analytics preference at any time from the preferences menu on the main page. You can also block or delete cookies through your browser settings, although some features, such as remembering your theme, may not work as expected.",
                ],
            },
            {
                heading: "Changes to this policy",
                paragraphs: [
                    "We may update this policy from time to time. Any changes will be posted on this page with an updated revision date.",
                ],
            },
        ],
    },
};
