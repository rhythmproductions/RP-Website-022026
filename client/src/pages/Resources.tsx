/* Editorial Minimalism — Magazine Confidence
 * Resources page with filterable content library
 */

import { Card } from "@/components/ui/card";
import Layout from "@/components/Layout";
import { useState } from "react";
import { Link } from "wouter";

type Category = "ALL" | "PRICING & COSTS" | "COMPARISONS" | "WHAT WORKS" | "HONEST TAKES" | "STRATEGY";

interface ResourceCard {
  category: Category;
  title: string;
  description: string;
  linkText: string;
}

const resources: ResourceCard[] = [
  {
    category: "PRICING & COSTS",
    title: "How Much Does Strategic Video Cost in the Okanagan? A Transparent Breakdown",
    description: "Everything that drives video investment — from $500 projects to $5,000/month retainers, and what you should expect at each level.",
    linkText: "Read Article →"
  },
  {
    category: "PRICING & COSTS",
    title: "What Should You Budget for Video Marketing in 2026?",
    description: "A practical budgeting framework based on your business size, goals, and growth stage.",
    linkText: "Read Article →"
  },
  {
    category: "COMPARISONS",
    title: "Video Strategist vs. Videographer vs. Agency: What's the Difference, and Which Do You Need?",
    description: "An honest comparison of your options — including when a full agency makes more sense than working with us.",
    linkText: "Read Article →"
  },
  {
    category: "COMPARISONS",
    title: "DIY vs. Professional Video: When Each Makes Sense",
    description: "Sometimes your phone is the right tool. Sometimes it isn't. Here's how to decide.",
    linkText: "Read Article →"
  },
  {
    category: "WHAT WORKS",
    title: "The 5 Types of Video That Actually Generate Revenue for Small Businesses",
    description: "Based on what we see working across dozens of businesses: the video formats that drive the most measurable results.",
    linkText: "Watch Video →"
  },
  {
    category: "WHAT WORKS",
    title: "How Okanagan Tourism Businesses Are Using Video to Attract Higher-Value Visitors",
    description: "Specific strategies working in the BC Interior tourism market.",
    linkText: "Read Article →"
  },
  {
    category: "HONEST TAKES",
    title: "When Video ISN'T the Right Investment for Your Business",
    description: "Sometimes the honest answer is 'not yet.' Here's how to know if your business is ready.",
    linkText: "Read Article →"
  },
  {
    category: "HONEST TAKES",
    title: "Why Most Business Videos Fail (And What to Do Instead)",
    description: "The three mistakes that kill 90% of business video content — and they have nothing to do with production quality.",
    linkText: "Read Article →"
  },
  {
    category: "STRATEGY",
    title: "What is Assignment Selling and Why Should Your Sales Team Care About Video?",
    description: "How to use video content to shorten your sales cycle and close better-fit clients.",
    linkText: "Read Article →"
  },
  {
    category: "STRATEGY",
    title: "The Psychology of Trust: Why Customers Buy From Businesses They've Watched",
    description: "The neuroscience behind why video builds trust faster than any other medium — and how to leverage it.",
    linkText: "Read Article →"
  }
];

export default function Resources() {
  const [activeFilter, setActiveFilter] = useState<Category>("ALL");

  const categories: Category[] = ["ALL", "PRICING & COSTS", "COMPARISONS", "WHAT WORKS", "HONEST TAKES", "STRATEGY"];

  const filteredResources = activeFilter === "ALL" 
    ? resources 
    : resources.filter(r => r.category === activeFilter);

  return (
    <Layout>
      {/* Section 1: Header */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center space-y-6">
            <h1 className="text-5xl md:text-6xl">Straight Answers About Video for Your Business</h1>
            <p className="text-xl text-muted-foreground leading-relaxed">
              No jargon. No sales pitch. Just honest, practical guidance to help you make informed decisions about video — whether you work with us or not.
            </p>
          </div>
        </div>
      </section>

      {/* Section 2: Content Grid */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-6xl mx-auto">
            {/* Filter Bar */}
            <div className="flex flex-wrap gap-3 justify-center mb-12">
              {categories.map((cat) => (
                <button
                  key={cat}
                  onClick={() => setActiveFilter(cat)}
                  className={`px-4 py-2 text-sm font-medium tracking-wide transition-colors rounded ${
                    activeFilter === cat
                      ? "bg-brand-red text-white"
                      : "bg-background text-foreground hover:bg-brand-charcoal hover:text-white"
                  }`}
                >
                  {cat}
                </button>
              ))}
            </div>

            {/* Content Cards */}
            <div className="grid md:grid-cols-2 gap-8">
              {filteredResources.map((resource, i) => (
                <Card key={i} className="p-8 space-y-4 hover:shadow-lg transition-shadow">
                  <span className="text-xs font-semibold tracking-wider uppercase text-brand-red">
                    {resource.category}
                  </span>
                  <h3 className="text-xl font-semibold leading-tight">
                    {resource.title}
                  </h3>
                  <p className="text-base text-muted-foreground">
                    {resource.description}
                  </p>
                  <Link href="/resources">
                    <a className="text-brand-red hover:underline inline-block">
                      {resource.linkText}
                    </a>
                  </Link>
                </Card>
              ))}
            </div>

            {filteredResources.length === 0 && (
              <div className="text-center py-12">
                <p className="text-lg text-muted-foreground">No resources found in this category.</p>
              </div>
            )}
          </div>
        </div>
      </section>
    </Layout>
  );
}
