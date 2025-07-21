const AppPromoPanel = () => {
  return (
    <div className="snap-center snap-always h-screen overflow-hidden p-4">
      <div className="relative flex flex-col justify-end h-full rounded-2xl overflow-hidden items-center">
        <img
          src="/mobile.jpg"
          alt="Mobile app interface displayed on a smartphone"
          loading="lazy"
          className="absolute inset-0 w-full h-full object-cover bg-zinc-200 dark:bg-zinc-800 dark:text-gray-400"
        />
        <div className="flex flex-col gap-1 md:gap-3 text-left w-[75%] lg:w-[60%] 2xl:w-[50%] p-7 pt-8 bg-white dark:bg-zinc-900 z-10 rounded-t-xl px-8">
          <h1 className="text-3xl md:text-5xl dark:text-white lg:text-5xl font-bold pb-2 uppercase">
            Headlines. Wherever You Are.
          </h1>
          <p className="md:text-md dark:text-gray-500">
            Get instant access to the news that matters most — no celebrity
            gossip, no political drama. Just real stories, delivered fast.
            Download the app and stay informed wherever you go.
          </p>

          <div className="flex flex-row gap-4 py-2">
            <a
              href="https://apps.apple.com"
              target="_blank"
              rel="noopener noreferrer"
            >
              <img
                src="https://developer.apple.com/assets/elements/badges/download-on-the-app-store.svg"
                alt="Download on the App Store"
                className="h-12"
              />
            </a>
            <a
              href="https://play.google.com/store"
              target="_blank"
              rel="noopener noreferrer"
            >
              <img
                src="https://upload.wikimedia.org/wikipedia/commons/7/78/Google_Play_Store_badge_EN.svg"
                alt="Get it on Google Play"
                className="h-12"
              />
            </a>
          </div>

          <div className="flex flex-col gap-2 md:gap-0 md:flex-row md:divide-x md:divide-gray-500">
            <p className="md:pr-3 text-md text-gray-500">Sean Conroy © 2025</p>
            <a
              href="/privacy"
              className="md:px-3 text-md text-gray-500 hover:underline"
            >
              Privacy & Legal
            </a>
            <a
              href="/terms"
              className="md:px-3 text-md text-gray-500 hover:underline"
            >
              Terms of Use
            </a>
            <a
              href="/terms"
              className="md:px-3 text-md text-gray-500 hover:underline"
            >
              Cookies
            </a>
            <a
              href="/contact"
              className="md:px-3 text-md text-gray-500 hover:underline"
            >
              Contact
            </a>
            <a
              href="/careers"
              className="md:px-3 text-md text-gray-500 hover:underline"
            >
              Careers
            </a>
            <a
              href="/newsletter"
              className="md:pl-3 text-md text-gray-500 hover:underline"
            >
              Newsletter
            </a>
          </div>
        </div>
      </div>
    </div>
  );
};

export default AppPromoPanel;
