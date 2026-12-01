# Vishva Mitra

Gujarati first, responsive homepage built with Next.js, TypeScript, Tailwind CSS, and reusable React components.

## Windows setup

1. Install the current Node.js LTS release from [nodejs.org](https://nodejs.org/), then reopen PowerShell.
2. In this folder, run `npm install`.
3. Run `npm run dev` and open [http://localhost:3000](http://localhost:3000).

You can also open `outputs/preview.html` in a browser for a standalone visual preview; Google Fonts and field photography need an internet connection.

## Current interactions

- Header links navigate to page sections; the service search gives visible feedback.
- The AI card simulates a demo response and clearly labels that a live AI provider is not connected.
- Login and service actions currently navigate to page sections; authentication and service data are not connected yet.
- Field photography and Gujarati/English fonts load from Unsplash and Google Fonts.

## Next development steps

1. Install Node.js and preview the homepage.
2. Add Supabase browser/server clients using environment variables. Use only the public anon key in browser code; keep service role credentials on the server.
3. Configure Supabase Phone OTP, Gujarati sign-in flow, and user profile tables.
4. Replace sample cards with verified scheme, mandi, weather, and crop guidance data.
5. Connect the AI chat to a protected server route and a Gujarati capable hosted or open model; use n8n for opt-in workflows.
6. Add privacy/terms pages, admin content tools, accessibility review, and production deployment.

No Supabase data or settings have been changed.

## Publish a shareable link

The app is ready for Vercel's Next.js hosting. Connect the GitHub repository in Vercel and deploy the project root; Vercel will build it with `npm run build` and provide a public HTTPS URL. Before deployment, create a GitHub repository and push this project folder, or open the existing repository as the workspace. Keep `.env.local` out of Git; the current homepage does not require Supabase credentials.
