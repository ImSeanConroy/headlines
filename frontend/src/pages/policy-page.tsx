import { ArrowLeft } from "lucide-react";

import { isPolicySlug, policies } from "@/components/data/policies";
import AppFrame from "@/components/layout/app-frame";
import SiteHeader from "@/components/layout/site-header";
import Footer from "@/components/footer";

interface PolicyPageProps {
  slug: string | undefined;
}

const PolicyPage = ({ slug }: PolicyPageProps) => {
  const policy = isPolicySlug(slug) ? policies[slug] : undefined;

  return (
    <AppFrame>
      <div className="flex w-full flex-1 flex-col gap-5 px-5 py-5 md:gap-6 md:px-10 md:pt-8 lg:overflow-y-auto">
        <SiteHeader />

        <main className="mx-auto w-full max-w-2xl flex-1 py-6 md:py-10">
          <a
            href="/"
            className="mb-6 inline-flex items-center gap-1.5 text-sm text-muted-foreground transition-colors hover:text-foreground"
          >
            <ArrowLeft className="h-4 w-4" />
            Back to today's headlines
          </a>

          {policy ? (
            <article className="flex flex-col gap-8">
              <header className="flex flex-col gap-2">
                <h1 className="text-3xl sm:text-4xl">{policy.title}</h1>
                <p className="text-sm text-muted-foreground">
                  Last updated {policy.lastUpdated}
                </p>
              </header>

              {policy.sections.map((section, index) => (
                <section key={section.heading ?? index} className="flex flex-col gap-3">
                  {section.heading && (
                    <h2 className="text-base font-medium">{section.heading}</h2>
                  )}
                  {section.paragraphs.map((paragraph, paragraphIndex) => (
                    <p
                      key={paragraphIndex}
                      className="text-sm leading-relaxed text-muted-foreground"
                    >
                      {paragraph}
                    </p>
                  ))}
                </section>
              ))}
            </article>
          ) : (
            <div className="flex flex-col gap-2">
              <h1 className="text-3xl sm:text-4xl">Page not found</h1>
              <p className="text-sm text-muted-foreground">
                We couldn't find the policy you were looking for.
              </p>
            </div>
          )}
        </main>

        <Footer className="py-4" />
      </div>
    </AppFrame>
  );
};

export default PolicyPage;
