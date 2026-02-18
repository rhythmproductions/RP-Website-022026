/* Editorial Minimalism — Magazine Confidence
 * Results page with case studies and measurable outcomes
 */

import { Button } from "@/components/ui/button";
import Layout from "@/components/Layout";
import { Link } from "wouter";

export default function Results() {
  return (
    <Layout>
      {/* Section 1: Header */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-6">
            <h1 className="text-5xl md:text-6xl">Results</h1>
            <p className="text-xl text-muted-foreground leading-relaxed">
              What happens when strategy drives the production.
            </p>
          </div>
        </div>
      </section>

      {/* Section 2: Case Studies */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-4xl mx-auto space-y-16">
            {/* Case Study 1 */}
            <div className="bg-background p-12 rounded space-y-6">
              <div className="border-l-4 border-brand-red pl-6">
                <h3 className="text-2xl font-semibold mb-2">[CLIENT NAME] — [INDUSTRY] — [LOCATION]</h3>
              </div>
              
              <div className="space-y-4">
                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE SITUATION</h4>
                  <p className="text-base leading-relaxed">
                    [2-3 sentences describing the client's business and starting point.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE CHALLENGE</h4>
                  <p className="text-base leading-relaxed">
                    [The specific problem or opportunity. Concrete and measurable.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE APPROACH</h4>
                  <p className="text-base leading-relaxed">
                    [What was done strategically — the diagnostic, the psychological framework, the content strategy decisions.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE RESULTS</h4>
                  <p className="text-base leading-relaxed">
                    [Measurable outcomes — inquiries, bookings, revenue, time saved, close rates.]
                  </p>
                </div>
              </div>

              <div className="pt-6 border-t border-border">
                <p className="text-lg italic leading-relaxed mb-4">
                  "[Direct testimonial quote from client]"
                </p>
                <p className="text-sm text-muted-foreground">
                  — [Name], [Title], [Business]
                </p>
              </div>
            </div>

            {/* Case Study 2 */}
            <div className="bg-background p-12 rounded space-y-6">
              <div className="border-l-4 border-brand-red pl-6">
                <h3 className="text-2xl font-semibold mb-2">[CLIENT NAME] — [INDUSTRY] — [LOCATION]</h3>
              </div>
              
              <div className="space-y-4">
                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE SITUATION</h4>
                  <p className="text-base leading-relaxed">
                    [2-3 sentences describing the client's business and starting point.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE CHALLENGE</h4>
                  <p className="text-base leading-relaxed">
                    [The specific problem or opportunity. Concrete and measurable.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE APPROACH</h4>
                  <p className="text-base leading-relaxed">
                    [What was done strategically — the diagnostic, the psychological framework, the content strategy decisions.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE RESULTS</h4>
                  <p className="text-base leading-relaxed">
                    [Measurable outcomes — inquiries, bookings, revenue, time saved, close rates.]
                  </p>
                </div>
              </div>

              <div className="pt-6 border-t border-border">
                <p className="text-lg italic leading-relaxed mb-4">
                  "[Direct testimonial quote from client]"
                </p>
                <p className="text-sm text-muted-foreground">
                  — [Name], [Title], [Business]
                </p>
              </div>
            </div>

            {/* Case Study 3 */}
            <div className="bg-background p-12 rounded space-y-6">
              <div className="border-l-4 border-brand-red pl-6">
                <h3 className="text-2xl font-semibold mb-2">[CLIENT NAME] — [INDUSTRY] — [LOCATION]</h3>
              </div>
              
              <div className="space-y-4">
                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE SITUATION</h4>
                  <p className="text-base leading-relaxed">
                    [2-3 sentences describing the client's business and starting point.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE CHALLENGE</h4>
                  <p className="text-base leading-relaxed">
                    [The specific problem or opportunity. Concrete and measurable.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE APPROACH</h4>
                  <p className="text-base leading-relaxed">
                    [What was done strategically — the diagnostic, the psychological framework, the content strategy decisions.]
                  </p>
                </div>

                <div>
                  <h4 className="text-lg font-semibold mb-2 text-brand-charcoal">THE RESULTS</h4>
                  <p className="text-base leading-relaxed">
                    [Measurable outcomes — inquiries, bookings, revenue, time saved, close rates.]
                  </p>
                </div>
              </div>

              <div className="pt-6 border-t border-border">
                <p className="text-lg italic leading-relaxed mb-4">
                  "[Direct testimonial quote from client]"
                </p>
                <p className="text-sm text-muted-foreground">
                  — [Name], [Title], [Business]
                </p>
              </div>
            </div>
          </div>

          {/* Footer note */}
          <div className="max-w-3xl mx-auto text-center mt-16 space-y-6">
            <p className="text-lg text-muted-foreground">
              More case studies are added as engagements are completed. Every client engagement is measured against real business outcomes.
            </p>
            <Link href="/contact">
              <Button size="lg" className="bg-brand-red hover:bg-brand-red/90 text-white">
                Start Your Own Results Story →
              </Button>
            </Link>
          </div>
        </div>
      </section>
    </Layout>
  );
}
