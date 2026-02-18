/* Editorial Minimalism — Magazine Confidence
 * Fixed navigation with refined typography and subtle interactions
 */

import { Button } from "@/components/ui/button";
import { Menu, X } from "lucide-react";
import { useState } from "react";
import { Link, useLocation } from "wouter";

export default function Navigation() {
  const [mobileMenuOpen, setMobileMenuOpen] = useState(false);
  const [location] = useLocation();

  const navLinks = [
    { href: "/about", label: "About" },
    { href: "/services", label: "Services" },
    { href: "/workshops", label: "Workshops" },
    { href: "/speaking", label: "Speaking" },
    { href: "/resources", label: "Resources" },
    { href: "/results", label: "Results" },
    { href: "/contact", label: "Contact" },
  ];

  return (
    <nav className="fixed top-0 left-0 right-0 bg-background/95 backdrop-blur-sm border-b border-border z-50">
      <div className="container mx-auto">
        <div className="flex items-center justify-between h-20">
          {/* Logo */}
          <Link href="/">
            <a className="flex items-center">
              <img
                src="/logo.png"
                alt="Rhythm Productions"
                className="h-10 w-auto"
              />
            </a>
          </Link>

          {/* Desktop Navigation */}
          <div className="hidden lg:flex items-center gap-8">
            {navLinks.map((link) => (
              <Link key={link.href} href={link.href}>
                <a
                  className={`text-sm tracking-wide transition-colors hover:text-brand-red ${
                    location === link.href
                      ? "text-brand-red"
                      : "text-foreground"
                  }`}
                >
                  {link.label}
                </a>
              </Link>
            ))}
            <Link href="/contact">
              <Button
                size="sm"
                className="bg-brand-red hover:bg-brand-red/90 text-white"
              >
                Start a Conversation →
              </Button>
            </Link>
          </div>

          {/* Mobile Menu Button */}
          <button
            className="lg:hidden p-2"
            onClick={() => setMobileMenuOpen(!mobileMenuOpen)}
            aria-label="Toggle menu"
          >
            {mobileMenuOpen ? (
              <X className="h-6 w-6" />
            ) : (
              <Menu className="h-6 w-6" />
            )}
          </button>
        </div>
      </div>

      {/* Mobile Menu */}
      {mobileMenuOpen && (
        <div className="lg:hidden bg-background border-t border-border">
          <div className="container py-6 flex flex-col gap-4">
            {navLinks.map((link) => (
              <Link key={link.href} href={link.href}>
                <a
                  className={`text-base py-2 block transition-colors hover:text-brand-red ${
                    location === link.href
                      ? "text-brand-red"
                      : "text-foreground"
                  }`}
                  onClick={() => setMobileMenuOpen(false)}
                >
                  {link.label}
                </a>
              </Link>
            ))}
            <Link href="/contact">
              <Button
                className="bg-brand-red hover:bg-brand-red/90 text-white w-full mt-2"
                onClick={() => setMobileMenuOpen(false)}
              >
                Start a Conversation →
              </Button>
            </Link>
          </div>
        </div>
      )}
    </nav>
  );
}
