/* Editorial Minimalism — Magazine Confidence
 * Contact page with calendar booking and direct contact information
 */

import { Card } from "@/components/ui/card";
import Layout from "@/components/Layout";

export default function Contact() {
  return (
    <Layout>
      {/* Header */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-6">
            <h1 className="text-5xl md:text-6xl">Start a Conversation</h1>
            <p className="text-xl text-muted-foreground leading-relaxed">
              Every engagement begins the same way — with a candid conversation to understand your business, your goals, and whether we're a good fit.
            </p>
            <p className="text-lg text-muted-foreground">
              No pitch deck. No sales pressure. If strategic video isn't right for you right now, I'll tell you honestly and point you in a better direction.
            </p>
          </div>
        </div>
      </section>

      {/* Book a Call Section */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="grid lg:grid-cols-2 gap-12 max-w-6xl mx-auto">
            {/* Left: Text */}
            <div className="space-y-6">
              <h3 className="text-3xl font-semibold">Book a 20-Minute Call</h3>
              <p className="text-lg leading-relaxed">
                The fastest way to get started. Pick a time that works and we'll have a focused conversation about your business and what you're looking to accomplish.
              </p>
            </div>

            {/* Right: Calendar Widget Placeholder */}
            <Card className="p-12 bg-background flex items-center justify-center min-h-[400px]">
              <div className="text-center text-muted-foreground">
                <p className="text-base">
                  [PLACEHOLDER: Embedded Calendly widget or a styled placeholder box reading "Calendar booking widget — connect Calendly or similar service"]
                </p>
              </div>
            </Card>
          </div>
        </div>
      </section>

      {/* Direct Contact */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto space-y-8">
            <h3 className="text-3xl font-semibold text-center">Prefer to reach out directly?</h3>
            <div className="text-center space-y-3 text-lg">
              <p>
                <span className="font-medium">Email:</span>{" "}
                <a href="mailto:mike@rhythmproductions.ca" className="text-brand-red hover:underline">
                  mike@rhythmproductions.ca
                </a>
              </p>
              <p>
                <span className="font-medium">Phone:</span> [PLACEHOLDER: phone number]
              </p>
              <p className="text-base text-muted-foreground pt-4">
                Based in Armstrong, BC — available for in-person meetings throughout the North Okanagan and BC Interior.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* What to Expect */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-3xl mx-auto space-y-8">
            <h3 className="text-3xl font-semibold text-center">What happens on the call</h3>
            <div className="space-y-6 text-lg leading-relaxed">
              <p>
                I'll ask you about your business, your customers, and what you've tried with video or marketing so far. You'll ask me whatever you need to determine if this is a fit. There's no hidden agenda — if we're aligned, I'll recommend a next step. If we're not, I'll tell you why and suggest alternatives.
              </p>
              <p>
                Typical next step for most businesses: the Video Strategy Diagnostic ($3,500), which gives us both the strategic foundation to make smart decisions about your video content.
              </p>
            </div>
          </div>
        </div>
      </section>
    </Layout>
  );
}
