/* Schema.org LocalBusiness and ProfessionalService markup for SEO */

import { useEffect } from "react";

export default function StructuredData() {
  useEffect(() => {
    const script = document.createElement("script");
    script.type = "application/ld+json";
    script.text = JSON.stringify({
      "@context": "https://schema.org",
      "@type": ["ProfessionalService", "LocalBusiness"],
      "name": "Rhythm Productions",
      "description": "Psychology-driven video strategy for businesses in the Okanagan and BC Interior. Strategy-first video production that builds trust and drives revenue.",
      "url": "https://rhythmproductions.ca",
      "telephone": "[PLACEHOLDER]",
      "email": "mike@rhythmproductions.ca",
      "address": {
        "@type": "PostalAddress",
        "addressLocality": "Armstrong",
        "addressRegion": "BC",
        "addressCountry": "CA"
      },
      "areaServed": [
        {
          "@type": "Place",
          "name": "North Okanagan"
        },
        {
          "@type": "Place",
          "name": "Shuswap"
        },
        {
          "@type": "Place",
          "name": "BC Interior"
        }
      ],
      "priceRange": "$$$$",
      "serviceType": [
        "Video Strategy",
        "Video Production",
        "Drone Services",
        "Business Workshops"
      ],
      "founder": {
        "@type": "Person",
        "name": "Mike",
        "jobTitle": "Video Strategist"
      }
    });
    
    document.head.appendChild(script);
    
    return () => {
      document.head.removeChild(script);
    };
  }, []);

  return null;
}
