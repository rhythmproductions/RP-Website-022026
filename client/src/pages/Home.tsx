/* Editorial Minimalism — Magazine Confidence
 * Home page with generous whitespace, refined typography, and exact spec copy
 */

import { Button } from "@/components/ui/button";
import { Card } from "@/components/ui/card";
import { Input } from "@/components/ui/input";
import Layout from "@/components/Layout";
import { Link } from "wouter";

export default function Home() {
  return (
    <Layout>
      {/* Section 1: Hero */}
      <section className="min-h-[90vh] flex items-center justify-center bg-background">
        <div className="container">
          <div className="max-w-4xl mx-auto text-center space-y-8">
            <h1 className="text-5xl md:text-6xl lg:text-7xl leading-tight">
              Your business has a story worth telling.
              <br />
              Most video doesn't tell it.
            </h1>
            <p className="text-xl md:text-2xl text-muted-foreground font-light max-w-3xl mx-auto leading-relaxed">
              I help businesses in the Okanagan and BC Interior turn their expertise into revenue through psychology-driven video strategy. Not just beautiful footage. Video that builds trust, moves buyers, and grows your business.
            </p>
            <div className="flex flex-col sm:flex-row items-center justify-center gap-4 pt-4">
              <Link href="/contact">
                <Button size="lg" className="bg-brand-red hover:bg-brand-red/90 text-white px-8">
                  Start a Conversation →
                </Button>
              </Link>
            </div>
            <p className="text-sm text-muted-foreground pt-4">
              <Link href="/resources">
                <a className="text-brand-red hover:underline">
                  Not sure if video strategy is right for you? Start with our free resources →
                </a>
              </Link>
            </p>
          </div>
        </div>
      </section>

      {/* Section 2: The Problem Statement */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-3xl mx-auto space-y-8">
            <h2 className="text-4xl md:text-5xl">Sound familiar?</h2>
            <div className="space-y-6 text-lg leading-relaxed">
              <p>
                You know your business needs video. Everyone says so. Maybe you've even invested in it before — hired someone, got some nice footage, posted it on your website and social media.
              </p>
              <p className="text-2xl md:text-3xl font-light text-brand-charcoal py-4">
                And then... nothing happened.
              </p>
              <p>
                No measurable increase in inquiries. No clear connection between the video and actual revenue. Just content that looks professional but doesn't move the needle.
              </p>
              <p>
                The problem isn't the production quality. The problem is that most video is made without strategy — without understanding the psychology of why people buy, what builds trust, and how to move a viewer from watching to acting.
              </p>
              <p className="font-medium">
                That's the gap I close.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Section 3: Positioning Statement */}
      <section className="py-24 md:py-32 bg-brand-dark text-white">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-8 mb-16">
            <h2 className="text-4xl md:text-5xl">Video Strategist, Not Videographer</h2>
            <div className="space-y-6 text-lg leading-relaxed">
              <p>
                Most video professionals start with a camera. I start with a question: What do you need this video to actually DO for your business?
              </p>
              <p>
                I combine sales psychology, storytelling frameworks, and professional production to create video content systems that build trust with your audience and drive measurable business outcomes.
              </p>
              <p>
                Based in the North Okanagan. Serving businesses across the BC Interior who are done guessing and ready for video that works.
              </p>
            </div>
          </div>

          {/* Three columns */}
          <div className="grid md:grid-cols-3 gap-8 max-w-5xl mx-auto">
            <div className="space-y-4">
              <h3 className="text-xl font-semibold">Psychology-Driven</h3>
              <p className="text-white/80 leading-relaxed">
                Every piece of content is built on an understanding of how your customers think, what drives their decisions, and what builds the trust that turns browsers into buyers.
              </p>
            </div>
            <div className="space-y-4">
              <h3 className="text-xl font-semibold">Strategy-First</h3>
              <p className="text-white/80 leading-relaxed">
                Before a single frame is shot, we build a documented content strategy tied to your business goals. You'll know exactly what we're creating, why, and what it should accomplish.
              </p>
            </div>
            <div className="space-y-4">
              <h3 className="text-xl font-semibold">Full Capability</h3>
              <p className="text-white/80 leading-relaxed">
                From ground-level production to licensed drone and aerial work, scripting to social cut-downs — one strategic partner handles everything. No coordination headaches.
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Section 4: Who This Is For */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="grid lg:grid-cols-5 gap-12 items-center max-w-6xl mx-auto">
            <div className="lg:col-span-3 space-y-6">
              <h2 className="text-4xl md:text-5xl">Built for businesses that are serious about growth</h2>
              <div className="space-y-6 text-lg leading-relaxed">
                <p>
                  The businesses that get the most from working with me share a few things in common:
                </p>
                <p>
                  They've outgrown the "my nephew has a camera" phase and want professional content that reflects the quality of what they do.
                </p>
                <p>
                  They understand that marketing isn't an expense — it's an investment that should generate measurable returns.
                </p>
                <p>
                  They're willing to be strategic and patient, knowing that a well-built content system compounds over time.
                </p>
                <p>
                  They're typically doing $500K to $5M+ in revenue and operate in industries where trust is the deciding factor — tourism, hospitality, professional services, health and wellness, real estate, agriculture, and specialty retail across the Okanagan, Shuswap, and BC Interior.
                </p>
              </div>
            </div>
            <div className="lg:col-span-2">
              <div className="bg-brand-light aspect-[4/5] rounded flex items-center justify-center text-brand-grey text-center p-8">
                <p className="text-sm">
                  [PLACEHOLDER IMAGE: Okanagan business landscape — winery, hotel exterior, or downtown Vernon streetscape. Dimensions: ~600x500px. Alt text: "Okanagan business landscape"]
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Section 5: How It Works */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-5xl mx-auto">
            <h2 className="text-4xl md:text-5xl text-center mb-16">From conversation to content system</h2>
            <div className="grid md:grid-cols-2 lg:grid-cols-4 gap-8">
              <div className="space-y-4">
                <div className="text-5xl font-light text-brand-red">01</div>
                <h3 className="text-xl font-semibold">THE CONVERSATION</h3>
                <p className="text-base leading-relaxed">
                  We start with a candid discussion about your business, your customers, and what's not working. No pitch. No pressure. Just a real conversation to determine if there's a fit.
                </p>
              </div>
              <div className="space-y-4">
                <div className="text-5xl font-light text-brand-red">02</div>
                <h3 className="text-xl font-semibold">THE DIAGNOSTIC</h3>
                <p className="text-base leading-relaxed">
                  If we're aligned, we conduct a deep-dive Video Strategy Diagnostic — auditing your current content, mapping your customer journey, and identifying the psychological triggers that drive buying decisions in your market.
                </p>
              </div>
              <div className="space-y-4">
                <div className="text-5xl font-light text-brand-red">03</div>
                <h3 className="text-xl font-semibold">THE BLUEPRINT</h3>
                <p className="text-base leading-relaxed">
                  You receive a documented Video Strategy Blueprint — a clear roadmap of exactly what content to create, why it matters, and how it connects to revenue. This is yours regardless of whether we continue working together.
                </p>
              </div>
              <div className="space-y-4">
                <div className="text-5xl font-light text-brand-red">04</div>
                <h3 className="text-xl font-semibold">THE SYSTEM</h3>
                <p className="text-base leading-relaxed">
                  For clients who want ongoing strategic video, we build a monthly content system — scripted, produced, and delivered on a predictable schedule. No guessing. No gaps. Just strategic content, consistently.
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Section 6: Social Proof */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <h2 className="text-4xl md:text-5xl text-center mb-16">What business owners are saying</h2>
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

      {/* Section 7: Big 5 Content Teaser */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center mb-16 space-y-4">
            <h2 className="text-4xl md:text-5xl">Honest answers to the questions you're actually asking</h2>
            <p className="text-lg text-muted-foreground">
              No gated content. No lead magnets. Just straightforward answers to help you make better decisions about video for your business.
            </p>
          </div>
          <div className="grid md:grid-cols-2 gap-8 max-w-5xl mx-auto">
            <Card className="p-8 space-y-4 hover:shadow-lg transition-shadow">
              <span className="text-xs font-semibold tracking-wider uppercase text-brand-red">PRICING</span>
              <h3 className="text-xl font-semibold">How Much Does Strategic Video Cost in the Okanagan?</h3>
              <p className="text-base text-muted-foreground">
                A transparent breakdown of what drives video investment — and what you should expect at every price point.
              </p>
              <Link href="/resources">
                <a className="text-brand-red hover:underline inline-block">Read Article →</a>
              </Link>
            </Card>
            <Card className="p-8 space-y-4 hover:shadow-lg transition-shadow">
              <span className="text-xs font-semibold tracking-wider uppercase text-brand-red">COMPARISONS</span>
              <h3 className="text-xl font-semibold">Video Strategist vs. Videographer: What's the Difference and Which Do You Need?</h3>
              <p className="text-base text-muted-foreground">
                Not every business needs a strategist. Here's how to know.
              </p>
              <Link href="/resources">
                <a className="text-brand-red hover:underline inline-block">Read Article →</a>
              </Link>
            </Card>
            <Card className="p-8 space-y-4 hover:shadow-lg transition-shadow">
              <span className="text-xs font-semibold tracking-wider uppercase text-brand-red">WHAT WORKS</span>
              <h3 className="text-xl font-semibold">The 5 Types of Video That Actually Generate Revenue for Small Businesses</h3>
              <p className="text-base text-muted-foreground">
                Not all video formats perform equally. Here's what works.
              </p>
              <Link href="/resources">
                <a className="text-brand-red hover:underline inline-block">Watch Video →</a>
              </Link>
            </Card>
            <Card className="p-8 space-y-4 hover:shadow-lg transition-shadow">
              <span className="text-xs font-semibold tracking-wider uppercase text-brand-red">HONEST TAKE</span>
              <h3 className="text-xl font-semibold">When Video ISN'T the Right Investment for Your Business</h3>
              <p className="text-base text-muted-foreground">
                Sometimes the honest answer is 'not yet.' Here's how to know.
              </p>
              <Link href="/resources">
                <a className="text-brand-red hover:underline inline-block">Read Article →</a>
              </Link>
            </Card>
          </div>
        </div>
      </section>

      {/* Section 8: Workshops Teaser */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="grid lg:grid-cols-5 gap-12 items-center max-w-6xl mx-auto">
            <div className="lg:col-span-3 space-y-6">
              <h2 className="text-4xl md:text-5xl">Reel Rockstar Workshops</h2>
              <div className="space-y-6 text-lg leading-relaxed">
                <p>
                  Not ready for a full video strategy engagement? Start by learning the fundamentals.
                </p>
                <p>
                  Our half-day workshops teach business owners and their teams how to create effective video content using just their phones — with the same psychology-driven frameworks we use in our full strategy programs.
                </p>
                <p>
                  Available for groups through chambers of commerce, business associations, and private corporate bookings.
                </p>
              </div>
              <Link href="/workshops">
                <Button variant="outline" size="lg" className="border-brand-charcoal text-brand-charcoal hover:bg-brand-charcoal hover:text-white">
                  See Upcoming Workshops →
                </Button>
              </Link>
            </div>
            <div className="lg:col-span-2">
              <div className="bg-brand-light aspect-[3/2] rounded flex items-center justify-center text-brand-grey text-center p-8">
                <p className="text-sm">
                  [PLACEHOLDER IMAGE: Workshop/presentation setting. Dimensions: ~600x400px. Alt text: "Reel Rockstar workshop session"]
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Section 9: Newsletter Signup */}
      <section id="newsletter" className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-2xl mx-auto text-center space-y-8">
            <h2 className="text-4xl md:text-5xl">The Signal — Weekly Video Strategy Insights</h2>
            <p className="text-lg text-muted-foreground">
              One email per week. No fluff. Practical insights on video strategy, buyer psychology, and what's actually working for businesses in the BC Interior.
            </p>
            <form className="flex flex-col sm:flex-row gap-4 max-w-md mx-auto">
              <Input
                type="email"
                placeholder="Your email address"
                className="flex-1"
              />
              <Button type="submit" className="bg-brand-red hover:bg-brand-red/90 text-white">
                Subscribe →
              </Button>
            </form>
          </div>
        </div>
      </section>

      {/* Section 10: Footer CTA */}
      <section className="py-24 md:py-32 bg-brand-dark text-white">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-8">
            <h2 className="text-4xl md:text-5xl">Ready to build a video strategy that actually works?</h2>
            <p className="text-lg text-white/80 leading-relaxed">
              Every engagement starts the same way — with a real conversation. No pitch deck. No obligation. Just a candid discussion about your business and whether strategic video is the right investment right now.
            </p>
            <Link href="/contact">
              <Button size="lg" className="bg-white text-brand-red hover:bg-white/90 px-8">
                Start a Conversation →
              </Button>
            </Link>
          </div>
        </div>
      </section>
    </Layout>
  );
}
