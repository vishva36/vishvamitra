'use client';

import Link from 'next/link';
import { useState } from 'react';
import { Leaf, Menu, X, ArrowUpRight } from 'lucide-react';

export default function Header() {
  const [menuOpen, setMenuOpen] = useState(false);
  const closeMenu = () => setMenuOpen(false);

  return <header className="header"><div className="container nav-wrap"><Link href="#home" className="brand" aria-label="વિશ્વ મિત્ર, હોમ"><span className="brand-mark"><Leaf size={22} fill="currentColor" /></span><span className="brand-type"><strong>વિશ્વ મિત્ર</strong><small>તમારો ડિજિટલ સાથી</small></span></Link>
    <nav className={`nav-links${menuOpen ? ' open' : ''}`} aria-label="મુખ્ય નેવિગેશન"><a onClick={closeMenu} href="#home">હોમ</a><a onClick={closeMenu} href="#services">સેવાઓ</a><a onClick={closeMenu} href="#about">અમારા વિશે</a><a onClick={closeMenu} href="#contact">સંપર્ક</a></nav>
    <div className="nav-actions"><button className="language" aria-label="ભાષા: ગુજરાતી">ગુ <span>⌄</span></button><a className="login-button" href="#login">લૉગ ઇન <ArrowUpRight size={15} /></a><button className="mobile-menu" aria-label={menuOpen ? 'મેનૂ બંધ કરો' : 'મેનૂ ખોલો'} aria-expanded={menuOpen} onClick={() => setMenuOpen(value => !value)}>{menuOpen ? <X /> : <Menu />}</button></div>
  </div></header>;
}
