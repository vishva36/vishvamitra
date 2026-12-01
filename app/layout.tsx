import type { Metadata } from 'next';
import './globals.css';

export const metadata: Metadata = { title: 'વિશ્વ મિત્ર | તમારા વિશ્વાસુ ડિજિટલ સાથી', description: 'ગુજરાતના ખેડૂતો માટે ખેતી, સરકારી યોજનાઓ અને રોજિંદી ડિજિટલ સેવાઓ — હવે એક જ જગ્યાએ.' };

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="gu"><body>{children}</body></html>;
}
