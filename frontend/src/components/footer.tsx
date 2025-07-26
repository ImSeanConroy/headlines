const Footer = () => {
  return (
    <div className="snap-center snap-always p-4">
      <div className="relative flex flex-col justify-end h-full rounded-2xl  bg-zinc-100 dark:bg-zinc-800/50">
        <div className="flex flex-col gap-1 md:gap-3 text-left w-[75%] lg:w-[60%] 2xl:w-[50%] p-7 pt-8 z-10 rounded-t-xl px-8">
          <h1 className="text-3xl md:text-5xl dark:text-white lg:text-5xl font-bold pb-2 uppercase">
            Ut enim ad minima veniam quis nostrum exercitationem ullam
          </h1>
          <p className="md:text-md dark:text-gray-500">
            Lorem ipsum dolor sit amet consectetur. Egestas euismod nec sit sed
            massa turpis in. Sit praesent arcu leo lectus pellentesque. Ornare
            elit orci morbi volutpat. Ut fermentum lorem morbi quis risus amet
            urna. Urna egestas lorem.
          </p>
        </div>
      </div>

      <div className="relative flex flex-col justify-end h-full rounded-2xl items-start lg:items-center bg-white dark:bg-zinc-900">
        <div className="flex flex-col gap-1 md:gap-3 text-left p-7 pt-8 z-10 rounded-t-xl px-8">
          <div className="flex flex-col gap-2 lg:gap-0 lg:flex-row lg:divide-x lg:divide-gray-500 pt-4 lg:pt-10">
            <p className="md:pr-3 text-md text-gray-500">Sean Conroy © 2025</p>
            <a
              href="/privacy"
              className="lg:px-3 text-md text-gray-500 hover:underline"
            >
              Privacy & Legal
            </a>
            <a
              href="/terms"
              className="lg:px-3 text-md text-gray-500 hover:underline"
            >
              Terms of Use
            </a>
            <a
              href="/cookies"
              className="lg:px-3 text-md text-gray-500 hover:underline"
            >
              Cookies
            </a>
            <a
              href="/contact"
              className="lg:px-3 text-md text-gray-500 hover:underline"
            >
              Contact
            </a>
            <a
              href="/careers"
              className="lg:px-3 text-md text-gray-500 hover:underline"
            >
              Careers
            </a>
            <a
              href="/newsletter"
              className="lg:pl-3 text-md text-gray-500 hover:underline"
            >
              Newsletter
            </a>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Footer;
