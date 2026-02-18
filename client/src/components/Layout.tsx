/* Editorial Minimalism — Magazine Confidence
 * Layout wrapper with navigation and footer
 */

import { ReactNode } from "react";
import Footer from "./Footer";
import Navigation from "./Navigation";
import StructuredData from "./StructuredData";

interface LayoutProps {
  children: ReactNode;
}

export default function Layout({ children }: LayoutProps) {
  return (
    <div className="min-h-screen flex flex-col">
      <StructuredData />
      <Navigation />
      <main className="flex-1 pt-20">{children}</main>
      <Footer />
    </div>
  );
}
