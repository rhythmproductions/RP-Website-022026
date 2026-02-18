/* Editorial Minimalism — Magazine Confidence
 * About page with Mike's story and credentials
 */

import Layout from "@/components/Layout";

export default function About() {
  return (
    <Layout>
      {/* Section 1: Opening */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="grid lg:grid-cols-5 gap-12 items-start max-w-6xl mx-auto">
            <div className="lg:col-span-2">
              <div className="bg-brand-light aspect-[4/5] rounded flex items-center justify-center text-brand-grey text-center p-8 sticky top-32">
                <p className="text-sm">
                  [PLACEHOLDER: Professional headshot or photo of Mike working with a client / at a shoot. Alt text: "Mike, Video Strategist at Rhythm Productions"]
                </p>
              </div>
            </div>
            <div className="lg:col-span-3 space-y-6">
              <h1 className="text-4xl md:text-5xl lg:text-6xl">The Unlikely Combination That Changes Everything</h1>
              <div className="space-y-6 text-lg leading-relaxed">
                <p>
                  Most video professionals come from film school or creative agencies. I came from aircraft hangars and industrial sales floors.
                </p>
                <p>
                  Before I ever picked up a camera professionally, I spent years as an Aircraft Maintenance Engineer — learning systems thinking, precision, and the discipline of getting complex things right. Then I spent a decade in industrial sales and vendor management with companies like Parker Hannifin — learning how buyers actually make decisions, what builds trust in high-stakes purchases, and why most marketing falls flat.
                </p>
                <p>
                  When I eventually combined that sales psychology background with professional video production, something clicked. I wasn't just making pretty pictures. I was building communication systems designed around how people actually think, decide, and buy.
                </p>
                <p className="font-medium">
                  That's what Rhythm Productions is built on: the understanding that video isn't an art project — it's a business tool. And like any tool, its effectiveness depends entirely on the strategy behind it.
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Section 2: The Approach */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-4xl mx-auto space-y-12">
            <div className="text-center space-y-4">
              <h2 className="text-4xl md:text-5xl">Three lenses. One strategic framework.</h2>
              <p className="text-lg text-muted-foreground">
                Every piece of content I create is viewed through three lenses that most video professionals never consider:
              </p>
            </div>
            <div className="grid md:grid-cols-3 gap-8">
              <div className="space-y-4">
                <h3 className="text-xl font-semibold">SALES PSYCHOLOGY</h3>
                <p className="text-base leading-relaxed">
                  How does your customer actually make buying decisions? What triggers trust? What creates resistance? What moves someone from "interested" to "invested"? Understanding these dynamics is the difference between video that looks great and video that performs.
                </p>
              </div>
              <div className="space-y-4">
                <h3 className="text-xl font-semibold">STRATEGIC STORYTELLING</h3>
                <p className="text-base leading-relaxed">
                  Your business has a story — but it's not about you. It's about the transformation your customer experiences. Using proven narrative frameworks, we position your customer as the hero and your business as the guide that helps them succeed.
                </p>
              </div>
              <div className="space-y-4">
                <h3 className="text-xl font-semibold">SYSTEMATIC PRODUCTION</h3>
                <p className="text-base leading-relaxed">
                  Beautiful footage means nothing without a system to deploy it. I build content systems — planned, scheduled, and executed consistently — so your video presence compounds over time rather than living as isolated one-off projects.
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Section 3: Credentials */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto space-y-8">
            <h2 className="text-4xl md:text-5xl">Background</h2>
            <div className="space-y-4 text-lg">
              <div className="py-3 border-b border-border">
                Aircraft Maintenance Engineer (AME) — Transport Canada certified
              </div>
              <div className="py-3 border-b border-border">
                Industrial Sales & Territory Management — Parker Hannifin
              </div>
              <div className="py-3 border-b border-border">
                Vendor Managed Inventory & Supply Chain — National accounts
              </div>
              <div className="py-3 border-b border-border">
                RPAS Advanced Certification — Transport Canada (drone operations)
              </div>
              <div className="py-3 border-b border-border">
                StoryBrand Certified Framework practitioner
              </div>
              <div className="py-3 border-b border-border">
                Ongoing study: Consumer psychology, luxury sales methodology, value-based pricing for creative professionals
              </div>
              <div className="py-3">
                Based in Armstrong, BC. Working across the North Okanagan, Shuswap, Kamloops corridor, and broader BC Interior.
              </div>
            </div>
          </div>
        </div>
      </section>

      {/* Section 4: Personal Note */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="grid lg:grid-cols-5 gap-12 items-center max-w-6xl mx-auto">
            <div className="lg:col-span-3 space-y-6">
              <h2 className="text-4xl md:text-5xl">When I'm not building video strategy</h2>
              <p className="text-lg leading-relaxed">
                I shoot astrophotography under some of the darkest skies in Western Canada, maintain a vintage Ford Transit adventure van, and I'm a licensed amateur radio operator. I've lived in the North Okanagan long enough to know its rhythms, its business community, and why this region deserves better than cookie-cutter marketing.
              </p>
            </div>
            <div className="lg:col-span-2">
              <div className="bg-background aspect-[3/2] rounded flex items-center justify-center text-brand-grey text-center p-8">
                <p className="text-sm">
                  [PLACEHOLDER: Astrophotography shot, van, or Okanagan landscape. Dimensions: ~500x350px. Alt text: "North Okanagan night sky"]
                </p>
              </div>
            </div>
          </div>
        </div>
      </section>
    </Layout>
  );
}
