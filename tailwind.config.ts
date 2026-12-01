import type { Config } from 'tailwindcss';
export default { content: ['./app/**/*.{js,ts,jsx,tsx,mdx}', './components/**/*.{js,ts,jsx,tsx,mdx}'], theme: { extend: { colors: { forest: '#173f2d', leaf: '#74a75c', cream: '#f7f8f3' }, fontFamily: { gujarati: ['var(--font-body)'] } } }, plugins: [] } satisfies Config;
