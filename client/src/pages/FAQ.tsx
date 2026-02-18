/* Editorial Minimalism — Magazine Confidence
 * FAQ page with accordion-style expandable questions
 */

import {
  Accordion,
  AccordionContent,
  AccordionItem,
  AccordionTrigger,
} from "@/components/ui/accordion";
import Layout from "@/components/Layout";

export default function FAQ() {
  const faqs = [
    {
      question: "How is a Video Strategist different from a regular videographer?",
      answer: "A videographer focuses on production — operating a camera, editing footage, delivering a finished video. A video strategist focuses on the thinking behind the video: who is this for, what should it say, what psychological triggers drive your audience's decisions, and how does this piece fit into a larger system that generates measurable business results? I do both — but the strategy is what makes the production effective."
    },
    {
      question: "Do I need a Video Strategy Diagnostic before we can work together?",
      answer: "For retainer engagements, yes. The Diagnostic ensures we're building content on a solid strategic foundation rather than guessing. For standalone projects like aerial work or specific one-off needs, we can discuss those directly."
    },
    {
      question: "I've been quoted much less by other video people. Why?",
      answer: 'You\'re comparing different things. A videographer who quotes $500 to show up and shoot is selling production hours. I\'m selling a strategic system designed to generate business results. The question isn\'t "what does the video cost?" — it\'s "what will the video do for your business, and what is that worth?" If you need someone to simply point a camera, I\'m happy to recommend talented local videographers who do excellent work at lower price points.'
    },
    {
      question: "What if I just need one video, not an ongoing retainer?",
      answer: "One video isn't a strategy — it's a bet. That said, if you have a specific, well-defined need (a fundraising video, an event recap, a product launch piece), we can discuss project-based work. These typically range from $2,500 to $8,000+ depending on complexity and scope, and they still begin with a strategic conversation to make sure we're building something that actually works."
    },
    {
      question: "Can't I just do this myself with my phone?",
      answer: "For some types of content, absolutely — and I teach people how to do exactly that in my Reel Rockstar workshops. Phone content is perfect for day-to-day social media, behind-the-scenes, and authenticity-building. But for your cornerstone content — the pieces that represent your brand, address your customers' biggest questions, and drive purchasing decisions — professional strategy and production make a significant difference in results."
    },
    {
      question: "How long before I see results from a video strategy?",
      answer: "Some results are nearly immediate — better website engagement, stronger sales conversations, improved social media response. The compounding effects (search rankings, brand authority, referral generation) typically become noticeable within 3-6 months of consistent content. This is why our retainer commitments start at 3 months minimum — meaningful results require consistent effort."
    },
    {
      question: "Do you work outside the Okanagan?",
      answer: "My core market is the BC Interior — North Okanagan, Shuswap, Kamloops corridor, and Central Okanagan. For the right engagement, I'll travel anywhere in BC and beyond. Travel costs are included in retainer programs; for standalone projects, we discuss logistics on a case-by-case basis."
    },
    {
      question: "What about AI-generated video? Is professional video still worth it?",
      answer: "AI is changing production in real ways, and I use AI tools to enhance efficiency in my workflow. But AI can't do the strategic thinking — understanding your specific business, your specific customers, and the psychology that drives their specific decisions. The strategy is the value. The production tools will continue to evolve; the need for strategic thinking only increases."
    }
  ];

  return (
    <Layout>
      {/* Header */}
      <section className="py-24 md:py-32 bg-background">
        <div className="container">
          <div className="max-w-3xl mx-auto text-center">
            <h1 className="text-5xl md:text-6xl">Common Questions</h1>
          </div>
        </div>
      </section>

      {/* FAQ Accordion */}
      <section className="py-24 md:py-32 bg-brand-light">
        <div className="container">
          <div className="max-w-4xl mx-auto">
            <Accordion type="single" collapsible className="space-y-4">
              {faqs.map((faq, index) => (
                <AccordionItem
                  key={index}
                  value={`item-${index}`}
                  className="bg-background rounded-lg px-8 py-2 border-none"
                >
                  <AccordionTrigger className="text-left text-lg font-semibold hover:text-brand-red hover:no-underline">
                    {faq.question}
                  </AccordionTrigger>
                  <AccordionContent className="text-base leading-relaxed pt-4 pb-2">
                    {faq.answer}
                  </AccordionContent>
                </AccordionItem>
              ))}
            </Accordion>
          </div>
        </div>
      </section>
    </Layout>
  );
}
