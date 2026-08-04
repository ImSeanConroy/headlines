import { useCookieConsent } from "../context/cookie-provider";

const CookieConsentBanner = () => {
  const { accept, deny, bannerVisible } = useCookieConsent();
  if (!bannerVisible) return null;

  return (
    <div className="fixed inset-x-0 bottom-4 z-50 flex justify-start p-4 px-8">
      <div className="bg-white dark:bg-zinc-50 flex flex-col gap-3 border border-zinc-200 dark:border-zinc-700 p-4 rounded-3xl shadow-xl dark:bg-zinc-900">
        <div
          role="dialog"
          aria-labelledby="cookie-consent-title"
          aria-describedby="cookie-consent-description"
          className="w-full max-w-lg rounded-2xl border border-zinc-200 bg-white p-5 shadow-lg border border-zinc-200 dark:border-zinc-700 bg-zinc-50 dark:bg-zinc-800/50 "
        >
          <div className="flex flex-col gap-6 sm:flex-row sm:items-center sm:justify-between">
            <div className="flex-1">
              <p
                id="cookie-consent-description"
                className="text-sm leading-6 text-zinc-500"
              >
                We use cookies to improve your browsing experience and understand
                how our site is used. Analytics cookies are optional and do not
                affect the core functionality of the website.
              </p>
            </div>

            <div className="flex gap-3 sm:flex-col">
              <button
                type="button"
                onClick={deny}
                className="cursor-pointer min-w-24 rounded-lg dark:text-white border border-zinc-300 px-4 py-2 text-sm font-medium transition hover:bg-zinc-100 dark:border-zinc-600 dark:hover:bg-zinc-800"
              >
                Decline
              </button>

              <button
                type="button"
                onClick={accept}
                className="cursor-pointer min-w-24 rounded-lg bg-zinc-900 px-4 py-2 text-sm font-medium text-white transition hover:bg-zinc-700 dark:bg-white dark:text-zinc-900 dark:hover:bg-zinc-200"
              >
                Accept
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default CookieConsentBanner;