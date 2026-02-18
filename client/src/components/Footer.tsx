/* Editorial Minimalism — Magazine Confidence
 * Dark footer with refined typography and three-column layout
 */

import { Link } from "wouter";

export default function Footer() {
  return (
    <footer className="bg-brand-dark text-white">
      <div className="container py-16">
        {/* Logo and tagline */}
        <div className="mb-12">
          <img
            src="/logo.png"
            alt="Rhythm Productions"
            className="h-12 w-auto mb-4 brightness-0 invert"
          />
          <p className="text-sm text-white/70">
            Video Strategy for the BC Interior
          </p>
        </div>

        {/* Three columns */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-12 mb-12">
          {/* Column 1: Services */}
          <div>
            <h3 className="text-sm font-semibold tracking-wider uppercase mb-4 text-white/90">
              Services
            </h3>
            <ul className="space-y-3">
              <li>
                <Link href="/services#diagnostic">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    Video Strategy Diagnostic
                  </a>
                </Link>
              </li>
              <li>
                <Link href="/services#retainers">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    Strategic Video Retainers
                  </a>
                </Link>
              </li>
              <li>
                <Link href="/workshops">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    Reel Rockstar Workshops
                  </a>
                </Link>
              </li>
              <li>
                <Link href="/services#videonook">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    VideoNook Studio
                  </a>
                </Link>
              </li>
              <li>
                <Link href="/services#drone">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    Drone & Aerial
                  </a>
                </Link>
              </li>
            </ul>
          </div>

          {/* Column 2: Resources */}
          <div>
            <h3 className="text-sm font-semibold tracking-wider uppercase mb-4 text-white/90">
              Resources
            </h3>
            <ul className="space-y-3">
              <li>
                <Link href="/resources">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    How Much Does Video Cost?
                  </a>
                </Link>
              </li>
              <li>
                <Link href="/resources">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    Videographer vs. Strategist
                  </a>
                </Link>
              </li>
              <li>
                <Link href="/resources">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    5 Videos That Drive Revenue
                  </a>
                </Link>
              </li>
              <li>
                <Link href="/resources">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    When Video Isn't Right
                  </a>
                </Link>
              </li>
            </ul>
          </div>

          {/* Column 3: Connect */}
          <div>
            <h3 className="text-sm font-semibold tracking-wider uppercase mb-4 text-white/90">
              Connect
            </h3>
            <ul className="space-y-3">
              <li>
                <Link href="/contact">
                  <a className="text-sm text-white/70 hover:text-brand-red transition-colors">
                    Start a Conversation
                  </a>
                </Link>
              </li>
              <li>
                <a
                  href="#newsletter"
                  className="text-sm text-white/70 hover:text-brand-red transition-colors"
                >
                  Newsletter Signup
                </a>
              </li>
              <li>
                <a
                  href="https://linkedin.com"
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-sm text-white/70 hover:text-brand-red transition-colors"
                >
                  LinkedIn
                </a>
              </li>
              <li>
                <a
                  href="https://youtube.com"
                  target="_blank"
                  rel="noopener noreferrer"
                  className="text-sm text-white/70 hover:text-brand-red transition-colors"
                >
                  YouTube
                </a>
              </li>
            </ul>
          </div>
        </div>

        {/* Bottom bar */}
        <div className="pt-8 border-t border-white/10">
          <div className="flex flex-col md:flex-row justify-between items-center gap-4 text-sm text-white/60">
            <p>Armstrong, BC | Serving the North Okanagan, Shuswap, and BC Interior</p>
            <p>© 2026 Rhythm Productions</p>
          </div>
        </div>
      </div>
    </footer>
  );
}
