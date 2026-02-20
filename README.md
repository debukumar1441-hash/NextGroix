# NextGrowix

Premium AI Powered Business Growth platform built with Next.js 14 and integrated with Vercel Speed Insights.

## Features

- 🚀 Built with Next.js 14 (App Router)
- ⚡ Vercel Speed Insights integrated for performance monitoring
- 📱 Fully responsive design
- 🎨 Modern UI with smooth animations
- 💬 Contact form with WhatsApp integration

## Services

- Digital Marketing
- Business Development
- Sales Optimization
- AI Advertising

## Getting Started

### Prerequisites

- Node.js 18+ or Bun
- npm, yarn, pnpm, or bun

### Installation

1. Clone the repository:
```bash
git clone https://github.com/debukumar1441-hash/NextGroix.git
cd NextGroix
```

2. Install dependencies:
```bash
npm install
# or
yarn install
# or
pnpm install
# or
bun install
```

3. Run the development server:
```bash
npm run dev
# or
yarn dev
# or
pnpm dev
# or
bun dev
```

4. Open [http://localhost:3000](http://localhost:3000) in your browser.

## Speed Insights

This project uses Vercel Speed Insights to monitor and analyze real user performance metrics.

### Features:
- Real User Monitoring (RUM)
- Core Web Vitals tracking
- Performance analytics dashboard
- Automatic route tracking

### How it works:

The `<SpeedInsights />` component is integrated in the root layout (`app/layout.tsx`):

```tsx
import { SpeedInsights } from '@vercel/speed-insights/next'

export default function RootLayout({ children }) {
  return (
    <html lang="en">
      <body>
        {children}
        <SpeedInsights />
      </body>
    </html>
  )
}
```

When deployed to Vercel, the Speed Insights will automatically:
1. Track page load performance
2. Monitor Core Web Vitals (LCP, FID, CLS)
3. Provide real-time analytics in your Vercel dashboard

### Viewing Speed Insights

1. Deploy your app to Vercel
2. Go to your Vercel dashboard
3. Select your project
4. Click the "Speed Insights" tab
5. Enable Speed Insights if not already enabled

## Deployment

### Deploy to Vercel

The easiest way to deploy this Next.js app is using [Vercel](https://vercel.com):

```bash
vercel deploy
```

Or connect your GitHub repository to Vercel for automatic deployments on every push.

[![Deploy with Vercel](https://vercel.com/button)](https://vercel.com/new/clone?repository-url=https://github.com/debukumar1441-hash/NextGroix)

## Project Structure

```
NextGroix/
├── app/
│   ├── layout.tsx      # Root layout with Speed Insights
│   ├── page.tsx        # Home page
│   └── globals.css     # Global styles
├── public/             # Static assets
├── next.config.js      # Next.js configuration
├── package.json        # Dependencies
└── tsconfig.json       # TypeScript configuration
```

## Contact

- 📞 Phone: 8757727128
- 📧 Email: debukumar1441@gmail.com
- 💬 WhatsApp: [Chat with us](https://wa.me/918757727128)

## License

© 2026 NextGrowix. All Rights Reserved.
