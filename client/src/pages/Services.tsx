/* Editorial Minimalism — Magazine Confidence
 * Services page with transparent pricing and detailed offerings
 */

import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import Layout from "@/components/Layout";
import { Check } from "lucide-react";
import { Link } from "wouter";

export default function Services() {
  return (
    <Layout>
      {/* Section 1: Header */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-6">
            <h1 className="text-5xl md:text-6xl">Strategic Video Services</h1>
            <p className="text-xl text-muted-foreground leading-relaxed">
              Every engagement is built on strategy first. We don't start with a camera — we start with your business goals and work backward to determine exactly what content will get you there.
            </p>
          </div>
        </div>
      </section>

      {/* Section 2: Video Strategy Diagnostic */}
      <section id="diagnostic" className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-4xl mx-auto">
            <div className="border-l-4 border-brand-red pl-8 mb-8">
              <h2 className="text-4xl md:text-5xl mb-2">Video Strategy Diagnostic</h2>
              <p className="text-lg text-brand-grey">The foundation everything else is built on.</p>
            </div>
            <div className="space-y-6 text-lg leading-relaxed mb-8">
              <p>
                Before we produce a single frame of video, we need to understand your business, your customers, and the gap between where you are and where you want to be.
              </p>
              <p>
                The Video Strategy Diagnostic is a deep-dive engagement where I audit your current content and marketing presence, map your customer journey from awareness to purchase, identify the psychological triggers and trust-builders specific to your audience, and deliver a documented Video Strategy Blueprint you can act on immediately.
              </p>
              <p>
                This isn't a free consultation disguised as a sales pitch. It's a paid strategic engagement that delivers standalone value. You'll receive a comprehensive blueprint that any qualified production team could execute — though most clients choose to continue working with us because we designed the strategy and understand it best.
              </p>
            </div>
            <div className="bg-background p-8 rounded space-y-4 mb-8">
              <h3 className="text-xl font-semibold mb-4">What's Included</h3>
              <div className="space-y-3">
                {[
                  "Pre-engagement questionnaire and business review",
                  "90-minute in-person or virtual diagnostic session",
                  "Customer journey mapping for your specific business",
                  "Competitive content audit",
                  "Psychological trigger identification for your audience",
                  "Documented Video Strategy Blueprint with prioritized content concepts, scripting frameworks, and 90-day content calendar",
                  "30-minute follow-up call to review the blueprint and answer questions"
                ].map((item, i) => (
                  <div key={i} className="flex items-start gap-3">
                    <span className="text-brand-charcoal">—</span>
                    <span>{item}</span>
                  </div>
                ))}
              </div>
            </div>
            <div className="flex flex-col sm:flex-row items-center justify-between gap-6 p-8 bg-background rounded">
              <div>
                <p className="text-3xl font-semibold mb-2">Investment: $3,500</p>
                <p className="text-base text-muted-foreground">Blueprint delivered within 10 business days of diagnostic session.</p>
              </div>
              <Link href="/contact">
                <Button size="lg" className="bg-brand-red hover:bg-brand-red/90 text-white">
                  Schedule a Conversation About Your Diagnostic →
                </Button>
              </Link>
            </div>
          </div>
        </div>
      </section>

      {/* Section 3: Strategic Video Retainers */}
      <section id="retainers" className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center mb-16 space-y-4">
            <h2 className="text-4xl md:text-5xl">Strategic Video Retainers</h2>
            <p className="text-lg text-muted-foreground">
              Ongoing video content built on your strategy — scripted, produced, and delivered on a predictable schedule so your content compounds over time. All retainer programs are built on a completed Video Strategy Diagnostic or equivalent strategic foundation.
            </p>
          </div>
          
          <div className="grid lg:grid-cols-3 gap-8 max-w-6xl mx-auto">
            {/* AUTHORITY - Featured */}
            <Card className="p-8 space-y-6 border-2 border-brand-red relative">
              <div className="absolute -top-3 left-8 bg-brand-red text-white px-4 py-1 text-xs font-semibold tracking-wider uppercase">
                RECOMMENDED
              </div>
              <div>
                <h3 className="text-2xl font-semibold mb-2">AUTHORITY</h3>
                <p className="text-base text-muted-foreground">Your complete strategic video operation.</p>
              </div>
              <div className="border-t border-b border-border py-4">
                <p className="text-4xl font-semibold mb-1">$5,000<span className="text-xl text-muted-foreground">/month</span></p>
                <p className="text-sm text-muted-foreground">12-month commitment</p>
              </div>
              <div className="space-y-3">
                {[
                  "8-10 strategic content pieces per month",
                  "Monthly strategy session",
                  'Full "They Ask, You Answer" implementation',
                  "Assignment Selling video library",
                  "Drone and aerial integration",
                  "Full scripting and creative direction",
                  "Quarterly business impact review",
                  "Quarterly on-site sales team training"
                ].map((item, i) => (
                  <div key={i} className="flex items-start gap-3">
                    <Check className="h-5 w-5 text-brand-red flex-shrink-0 mt-0.5" />
                    <span className="text-sm">{item}</span>
                  </div>
                ))}
              </div>
            </Card>

            {/* GROWTH */}
            <Card className="p-8 space-y-6">
              <div>
                <h3 className="text-2xl font-semibold mb-2">GROWTH</h3>
                <p className="text-base text-muted-foreground">Strategic consistency at scale.</p>
              </div>
              <div className="border-t border-b border-border py-4">
                <p className="text-4xl font-semibold mb-1">$3,000<span className="text-xl text-muted-foreground">/month</span></p>
                <p className="text-sm text-muted-foreground">6-month commitment</p>
              </div>
              <div className="space-y-3">
                {[
                  "4-5 strategic videos per month with social cuts",
                  "Bi-monthly strategy session",
                  '"They Ask, You Answer" content implementation',
                  "Drone integration as needed",
                  "Scripting and creative direction",
                  "Bi-annual business impact review"
                ].map((item, i) => (
                  <div key={i} className="flex items-start gap-3">
                    <Check className="h-5 w-5 text-brand-charcoal flex-shrink-0 mt-0.5" />
                    <span className="text-sm">{item}</span>
                  </div>
                ))}
              </div>
            </Card>

            {/* FOUNDATION */}
            <Card className="p-8 space-y-6">
              <div>
                <h3 className="text-2xl font-semibold mb-2">FOUNDATION</h3>
                <p className="text-base text-muted-foreground">The strategic starting point.</p>
              </div>
              <div className="border-t border-b border-border py-4">
                <p className="text-4xl font-semibold mb-1">$1,800<span className="text-xl text-muted-foreground">/month</span></p>
                <p className="text-sm text-muted-foreground">3-month commitment</p>
              </div>
              <div className="space-y-3">
                {[
                  "2-3 strategic videos per month",
                  "Quarterly strategy session",
                  "Core messaging and positioning videos",
                  "Creative direction and scripting",
                  "Drone integration as needed"
                ].map((item, i) => (
                  <div key={i} className="flex items-start gap-3">
                    <Check className="h-5 w-5 text-brand-charcoal flex-shrink-0 mt-0.5" />
                    <span className="text-sm">{item}</span>
                  </div>
                ))}
              </div>
            </Card>
          </div>

          <div className="max-w-3xl mx-auto text-center mt-16 space-y-6">
            <h3 className="text-2xl font-semibold">Not sure which level is right?</h3>
            <p className="text-lg leading-relaxed">
              Start with a conversation. We'll discuss your goals, your current situation, and I'll give you an honest recommendation — even if that recommendation is "you're not ready for a retainer yet."
            </p>
            <p className="text-lg leading-relaxed">
              The Video Strategy Diagnostic is the best starting point for most businesses. It gives us both the clarity we need to determine the right level of engagement.
            </p>
            <Link href="/contact">
              <Button size="lg" className="bg-brand-red hover:bg-brand-red/90 text-white">
                Start a Conversation →
              </Button>
            </Link>
          </div>
        </div>
      </section>

      {/* Section 4: VideoNook Creator Studio */}
      <section id="videonook" className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="grid lg:grid-cols-5 gap-12 items-center max-w-6xl mx-auto">
            <div className="lg:col-span-3 space-y-6">
              <h2 className="text-4xl md:text-5xl">VideoNook Creator Studio</h2>
              <p className="text-lg leading-relaxed">
                A professional, purpose-built video environment for businesses that want a polished content setting without the overhead of building their own studio.
              </p>
              <div className="space-y-6">
                <div className="bg-background p-6 rounded">
                  <h3 className="text-xl font-semibold mb-2">GUIDED SESSIONS</h3>
                  <p className="text-2xl font-semibold text-brand-red mb-2">$500/half-day</p>
                  <p className="text-base">
                    Book a half-day studio session with coaching and basic production support. Ideal for businesses coming out of a Reel Rockstar workshop who want a professional environment to execute their content plan.
                  </p>
                </div>
                <div className="bg-background p-6 rounded">
                  <h3 className="text-xl font-semibold mb-2">SELF-SERVE BOOKINGS</h3>
                  <p className="text-2xl font-semibold text-brand-red mb-2">$200/hour</p>
                  <p className="text-base">
                    For returning clients who've been through training and know the ropes. Book the space, use the equipment, and create at your own pace.
                  </p>
                </div>
              </div>
              <Link href="/contact">
                <Button variant="outline" size="lg" className="border-brand-charcoal text-brand-charcoal hover:bg-brand-charcoal hover:text-white">
                  Check Availability →
                </Button>
              </Link>
            </div>
            <div className="lg:col-span-2">
              <div className="bg-background aspect-[3/2] rounded flex items-center justify-center text-brand-grey text-center p-8">
                <p className="text-sm">
                  [PLACEHOLDER: Studio space or professional video setup. ~500x350px. Alt text: "VideoNook Creator Studio"]
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Section 5: Drone & Aerial */}
      <section id="drone" className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-6xl mx-auto space-y-12">
            <div className="bg-brand-light aspect-[21/9] rounded flex items-center justify-center text-brand-grey text-center p-8">
              <p className="text-sm">
                [PLACEHOLDER: Aerial/drone shot of Okanagan landscape. Full-width, ~1200x400px. Alt text: "Aerial view of the North Okanagan"]
              </p>
            </div>
            <div className="max-w-3xl mx-auto space-y-6">
              <h2 className="text-4xl md:text-5xl">Drone & Aerial Services</h2>
              <div className="space-y-6 text-lg leading-relaxed">
                <p>
                  Licensed (Transport Canada RPAS Advanced) and insured for commercial drone operations throughout the BC Interior.
                </p>
                <p>
                  For strategic video retainer clients, aerial and drone work is integrated into your content program at no additional line-item cost. It's a production tool in service of the strategy, not a separate upsell.
                </p>
                <p>
                  Standalone aerial services are available for specific applications:
                </p>
              </div>
            </div>
            <div className="grid md:grid-cols-3 gap-8 max-w-5xl mx-auto">
              <Card className="p-6 space-y-4">
                <h3 className="text-xl font-semibold">REAL ESTATE & PROPERTY</h3>
                <p className="text-2xl font-semibold text-brand-red">$600–$1,000<span className="text-base text-muted-foreground">/property</span></p>
                <p className="text-base">
                  Aerial tours, photography, and video for residential and commercial real estate.
                </p>
              </Card>
              <Card className="p-6 space-y-4">
                <h3 className="text-xl font-semibold">COMMERCIAL & MAPPING</h3>
                <p className="text-2xl font-semibold text-brand-red">$250<span className="text-base text-muted-foreground">/hour</span></p>
                <p className="text-sm text-muted-foreground mb-2">(2-hour minimum)</p>
                <p className="text-base">
                  Construction progress, agricultural surveys, event coverage, property documentation.
                </p>
              </Card>
              <Card className="p-6 space-y-4">
                <h3 className="text-xl font-semibold">THERMAL IMAGING & INSPECTION</h3>
                <p className="text-2xl font-semibold text-brand-red">$200<span className="text-base text-muted-foreground">/hour</span></p>
                <p className="text-sm text-muted-foreground mb-2">(2-hour minimum)</p>
                <p className="text-base">
                  Building envelope inspection, solar panel assessment, search and rescue support.
                </p>
              </Card>
            </div>
            <div className="text-center">
              <Link href="/contact">
                <Button size="lg" className="bg-brand-red hover:bg-brand-red/90 text-white">
                  Discuss Your Aerial Needs →
                </Button>
              </Link>
            </div>
          </div>
        </div>
      </section>
    </Layout>
  );
}
