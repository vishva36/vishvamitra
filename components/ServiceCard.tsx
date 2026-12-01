import type { LucideIcon } from 'lucide-react';
import { ArrowUpRight } from 'lucide-react';

export default function ServiceCard({ icon: Icon, title, en, description, tint, href = '#popular' }: { icon: LucideIcon; title: string; en: string; description: string; tint: string; href?: string }) {
  return <a href={href} className="service-card"><div className={`service-icon ${tint}`}><Icon size={22} strokeWidth={1.8} /></div><div className="service-copy"><h3>{title}</h3><span>{en}</span><p>{description}</p></div><ArrowUpRight className="card-arrow" size={18} /></a>;
}
