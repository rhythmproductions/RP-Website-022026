/* Editorial Minimalism — Magazine Confidence
 * Workshops page with Reel Rockstar program details
 */

import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import Layout from "@/components/Layout";
import { Link } from "wouter";

export default function Workshops() {
  return (
    <Layout>
      {/* Section 1: Hero */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-6">
            <h1 className="text-5xl md:text-6xl">Reel Rockstar Workshops</h1>
            <p className="text-xl text-muted-foreground leading-relaxed">
              Learn to create video content that actually drives business — using the phone in your pocket and the expertise in your head.
            </p>
          </div>
        </div>
      </section>

      {/* Section 2: Problem / Promise */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="grid lg:grid-cols-2 gap-12 max-w-6xl mx-auto">
            {/* Left: The Problem */}
            <div className="space-y-6">
              <h3 className="text-2xl font-semibold">THE PROBLEM</h3>
              <div className="space-y-4 text-lg leading-relaxed">
                <p>
                  You know you should be creating video content for your business. Every marketing expert says so. But every time you try, you freeze up:
                </p>
                <div className="space-y-2 pl-6">
                  <p>"I don't know what to say."</p>
                  <p>"I hate being on camera."</p>
                  <p>"I don't have the equipment."</p>
                  <p>"I don't have time to figure this out."</p>
                </div>
                <p>
                  So the phone stays in your pocket and your competitors — even the ones who aren't as good as you — keep showing up in your customers' feeds.
                </p>
              </div>
            </div>

            {/* Right: The Promise */}
            <div className="space-y-6">
              <h3 className="text-2xl font-semibold">THE PROMISE</h3>
              <div className="space-y-4 text-lg leading-relaxed">
                <p>In one half-day workshop, you'll walk out with:</p>
                <div className="space-y-4">
                  <div className="flex items-start gap-3">
                    <span className="text-brand-red font-semibold">01</span>
                    <p>The psychology of why certain videos drive buying decisions and others get scrolled past</p>
                  </div>
                  <div className="flex items-start gap-3">
                    <span className="text-brand-red font-semibold">02</span>
                    <p>A clear framework for deciding what content to create based on the questions your customers are already asking</p>
                  </div>
                  <div className="flex items-start gap-3">
                    <span className="text-brand-red font-semibold">03</span>
                    <p>The confidence and technical basics to shoot professional-looking video on your phone</p>
                  </div>
                  <div className="flex items-start gap-3">
                    <span className="text-brand-red font-semibold">04</span>
                    <p>A 30-day content plan customized to YOUR business</p>
                  </div>
                </div>
                <p className="font-medium">
                  No fluff. No theory without practice. You'll actually create content during the workshop and leave with something you can publish that day.
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Section 3: Workshop Formats */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="grid md:grid-cols-3 gap-8 max-w-6xl mx-auto">
            <Card className="p-8 space-y-6">
              <div>
                <h3 className="text-xl font-semibold mb-4">REEL ROCKSTAR — GROUP WORKSHOP</h3>
                <div className="space-y-2 text-base mb-6">
                  <p>Half-day intensive (3.5 hours)</p>
                  <p>10-20 participants</p>
                  <p>Hosted through chambers of commerce and business associations</p>
                </div>
                <p className="text-3xl font-semibold text-brand-red">$297<span className="text-base text-muted-foreground"> per participant</span></p>
              </div>
              <Button 
                variant="outline" 
                className="w-full border-brand-charcoal text-brand-charcoal hover:bg-brand-charcoal hover:text-white"
                onClick={() => document.getElementById('upcoming-dates')?.scrollIntoView({ behavior: 'smooth' })}
              >
                See Upcoming Workshops ↓
              </Button>
            </Card>

            <Card className="p-8 space-y-6">
              <div>
                <h3 className="text-xl font-semibold mb-4">REEL ROCKSTAR — PRIVATE TEAM SESSION</h3>
                <div className="space-y-2 text-base mb-6">
                  <p>Full-day intensive customized to your business</p>
                  <p>Up to 12 participants from your organization</p>
                  <p>On-site at your location or at VideoNook studio</p>
                </div>
                <p className="text-3xl font-semibold text-brand-red">$3,500<span className="text-base text-muted-foreground"> flat fee</span></p>
              </div>
              <Link href="/contact">
                <Button className="w-full bg-brand-red hover:bg-brand-red/90 text-white">
                  Book a Private Workshop →
                </Button>
              </Link>
            </Card>

            <Card className="p-8 space-y-6">
              <div>
                <h3 className="text-xl font-semibold mb-4">REEL ROCKSTAR — VIP COACHING</h3>
                <div className="space-y-2 text-base mb-6">
                  <p>2-hour private session, one-on-one</p>
                  <p>Completely customized to your business and goals</p>
                  <p>&nbsp;</p>
                </div>
                <p className="text-3xl font-semibold text-brand-red">$500</p>
              </div>
              <Link href="/contact">
                <Button className="w-full bg-brand-red hover:bg-brand-red/90 text-white">
                  Book Your VIP Session →
                </Button>
              </Link>
            </Card>
          </div>
        </div>
      </section>

      {/* Section 4: Testimonials */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <h2 className="text-4xl md:text-5xl text-center mb-16">What past participants have built</h2>
          <div className="grid md:grid-cols-3 gap-8 max-w-6xl mx-auto">
            {[1, 2, 3].map((i) => (
              <Card key={i} className="p-8 border-l-4 border-brand-red">
                <p className="text-base leading-relaxed mb-6 italic">
                  "[Testimonial text — ideally about business results, not just production quality]"
                </p>
                <p className="text-sm text-muted-foreground">
                  — [Name], [Title], [Business], [Location]
                </p>
              </Card>
            ))}
          </div>
        </div>
      </section>

      {/* Section 5: Upcoming Dates */}
      <section id="upcoming-dates" className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-3xl mx-auto space-y-12">
            <h2 className="text-4xl md:text-5xl text-center">Upcoming workshops</h2>
            <div className="space-y-6">
              <div className="p-6 bg-background rounded flex justify-between items-center">
                <div>
                  <p className="text-xl font-semibold">March 2026 — Vernon Chamber of Commerce</p>
                </div>
                <Button variant="outline" className="border-brand-charcoal text-brand-charcoal hover:bg-brand-charcoal hover:text-white">
                  Register
                </Button>
              </div>
              <div className="p-6 bg-background rounded flex justify-between items-center">
                <div>
                  <p className="text-xl font-semibold">April 2026 — Salmon Arm Innovation Centre</p>
                </div>
                <Button variant="outline" className="border-brand-charcoal text-brand-charcoal hover:bg-brand-charcoal hover:text-white">
                  Register
                </Button>
              </div>
              <div className="p-6 bg-background rounded flex justify-between items-center">
                <div>
                  <p className="text-xl font-semibold">May 2026 — Kelowna Business Association</p>
                </div>
                <Button variant="outline" className="border-brand-charcoal text-brand-charcoal hover:bg-brand-charcoal hover:text-white">
                  Register
                </Button>
              </div>
            </div>
            <div className="text-center space-y-4">
              <p className="text-lg">
                No workshops near you? Contact me about bringing Reel Rockstar to your community or organization.
              </p>
              <Link href="/contact">
                <Button size="lg" className="bg-brand-red hover:bg-brand-red/90 text-white">
                  Request a Workshop →
                </Button>
              </Link>
            </div>
          </div>
        </div>
      </section>

      {/* Section 6: Upsell Path */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-6">
            <h3 className="text-3xl font-semibold">What happens after the workshop?</h3>
            <p className="text-lg leading-relaxed">
              Many participants discover that they want to go deeper — either with strategic support for their content program or with professional production for their highest-stakes pieces.
            </p>
            <p className="text-lg leading-relaxed">
              If that's you, the natural next step is a Video Strategy Diagnostic, where we build a comprehensive content roadmap for your business. Workshop alumni receive priority scheduling for diagnostics.
            </p>
            <Link href="/services#diagnostic">
              <Button size="lg" variant="outline" className="border-brand-charcoal text-brand-charcoal hover:bg-brand-charcoal hover:text-white">
                Learn About the Video Strategy Diagnostic →
              </Button>
            </Link>
          </div>
        </div>
      </section>
    </Layout>
  );
}
