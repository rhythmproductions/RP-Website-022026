/* Editorial Minimalism — Magazine Confidence
 * Speaking page with keynote topics and booking information
 */

import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import Layout from "@/components/Layout";
import { Link } from "wouter";

export default function Speaking() {
  return (
    <Layout>
      {/* Header */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto space-y-6">
            <h1 className="text-5xl md:text-6xl">Speaking & Keynotes</h1>
            <p className="text-xl text-muted-foreground leading-relaxed">
              Available for keynote presentations, breakout sessions, and panel discussions at conferences, association meetings, and corporate events throughout Western Canada.
            </p>
          </div>
        </div>
      </section>

      {/* Signature Topics */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-5xl mx-auto space-y-12">
            <h2 className="text-4xl md:text-5xl text-center">Signature Topics</h2>
            <div className="space-y-8">
              <Card className="p-8 space-y-4">
                <h3 className="text-2xl font-semibold">The Psychology of Video That Sells</h3>
                <p className="text-lg leading-relaxed">
                  Why most business video fails — and the psychology-driven framework that fixes it. Your audience will leave understanding the three psychological triggers that determine whether a viewer watches and acts, or scrolls and forgets.
                </p>
              </Card>

              <Card className="p-8 space-y-4">
                <h3 className="text-2xl font-semibold">The Trust Economy: How Video Changes Everything</h3>
                <p className="text-lg leading-relaxed">
                  In an era where buyers make 70% of their purchasing decision before ever contacting a salesperson, trust is the currency that determines who gets the call. This keynote shows business leaders how strategic video content builds the trust that drives revenue.
                </p>
              </Card>

              <Card className="p-8 space-y-4">
                <h3 className="text-2xl font-semibold">Reel Rockstar: The Business Owner's Guide to Phone Video</h3>
                <p className="text-lg leading-relaxed">
                  A high-energy, hands-on presentation perfect for chambers of commerce, industry associations, and business conferences. Attendees learn the psychology and practical skills to create effective video content using just their phones.
                </p>
              </Card>
            </div>
          </div>
        </div>
      </section>

      {/* Speaking Fee & CTA */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-8">
            <div className="space-y-4">
              <h3 className="text-2xl font-semibold">Speaking Fee</h3>
              <p className="text-4xl font-semibold text-brand-red">$2,500 – $5,000</p>
              <p className="text-lg text-muted-foreground">
                Depending on audience size, presentation length, and travel requirements. Fee includes customization for your specific audience.
              </p>
            </div>
            <Link href="/contact">
              <Button size="lg" className="bg-brand-red hover:bg-brand-red/90 text-white">
                Contact for Speaking →
              </Button>
            </Link>
          </div>
        </div>
      </section>
    </Layout>
  );
}
