# 🎉 PartifulVibe - Event Planning & Mass SMS App

A lightweight event planning application with mass SMS capabilities, built for learning and personal use.

## 🎯 What This App Does

- **Event Management**: Create and manage events with RSVP functionality
- **Contact Management**: Import and organize contacts with tags and lists
- **Mass SMS**: Send event updates and reminders to contact lists
- **RSVP Tracking**: Public RSVP pages and response management
- **Reply Handling**: Process incoming SMS responses and keywords

## 🏗️ Project Structure

```
PartifulVibe/
├── app/                    # Next.js 14 application (main app)
├── packages/
│   └── types/            # Shared TypeScript types and schemas
├── workers/               # Cloudflare Workers for SMS webhooks
├── infra/                 # Database scripts, SQL, and deployment configs
└── .github/workflows/     # CI/CD automation
```

## 🚀 Tech Stack

- **Frontend**: Next.js 14 + React + TypeScript + Tailwind CSS
- **Backend**: Supabase (PostgreSQL + Auth + Real-time)
- **SMS**: Twilio (toll-free number for cost efficiency)
- **Webhooks**: Cloudflare Workers (free tier)
- **Deployment**: Vercel (frontend) + Supabase (backend)

## 📋 Development Timeline

**Phase 0**: Foundation & Setup (Week 1)
- [x] Environment setup and tooling
- [ ] Next.js app with Supabase Auth
- [ ] Database schema and RLS policies
- [ ] Basic UI framework

**Phase 1**: Contacts Management (Week 2)
- [ ] Contact CRUD operations
- [ ] CSV import and tag management
- [ ] Contact lists and relationships

**Phase 2**: Events & RSVP (Week 3)
- [ ] Event creation and management
- [ ] Public RSVP pages
- [ ] RSVP tracking and analytics

**Phase 3**: SMS Infrastructure (Week 4)
- [ ] Twilio integration
- [ ] Broadcast system with rate limiting
- [ ] Message tracking and analytics

**Phase 4**: Inbound SMS & Webhooks (Week 5)
- [ ] Cloudflare Worker setup
- [ ] Inbound message processing
- [ ] Reply management and threading

**Phase 5**: Polish & Optimization (Week 6)
- [ ] User experience improvements
- [ ] Analytics and reporting
- [ ] Performance optimization

## 🛠️ Getting Started

### Prerequisites
- Node.js 18+ and pnpm
- Supabase account
- Twilio account (for SMS functionality)

### Installation
1. Clone this repository
2. Install dependencies: `pnpm install`
3. Set up environment variables (see `.env.local.example`)
4. Run the development server: `pnpm dev`

## 🔑 Environment Variables

Create a `.env.local` file with:
```bash
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key
TWILIO_ACCOUNT_SID=your_twilio_sid
TWILIO_AUTH_TOKEN=your_twilio_token
TWILIO_FROM_NUMBER=your_twilio_number
```

## 📚 Learning Goals

This project is designed as a learning experience to understand:
- Modern web development with Next.js and React
- Database design and Row-Level Security
- SMS integration and webhook handling
- Real-time applications with Supabase
- TypeScript and modern JavaScript practices

## 🤝 Contributing

This is a personal learning project, but feedback and suggestions are welcome!

## 📄 License

ISC License - feel free to use this code for your own learning projects.

---

**Built with ❤️ for learning and event planning**
