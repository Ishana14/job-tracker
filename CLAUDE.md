# Job Application Tracker

A Kanban-style web app for tracking job applications across different stages: Applied, Interview, Offer, and Rejected.

## Stack

- **Framework**: Next.js 14 with App Router
- **Language**: TypeScript (strict mode)
- **Styling**: TailwindCSS 4
- **Backend**: Supabase (PostgreSQL + Auth)
- **Testing**: Vitest + React Testing Library
- **Deployment**: Vercel (ready to deploy)

## Quick Start

```bash
npm install
npm run dev
```

Then visit `http://localhost:3000`

## Commands

| Command | Purpose |
|---------|---------|
| `npm run dev` | Start dev server on localhost:3000 |
| `npm run build` | Production build |
| `npm start` | Run production server |
| `npm test` | Run tests in watch mode |
| `npm test:ui` | Run tests with UI dashboard |
| `npm run lint` | Run ESLint |

## Project Structure

```
job-tracker/
├── app/                 # Next.js App Router pages
│   ├── auth/           # Login/signup pages
│   ├── dashboard/      # Main app pages
│   └── api/            # API routes
├── components/         # Reusable React components
│   ├── kanban/        # Kanban board components
│   └── forms/         # Form components
├── lib/               # Utilities and helpers
│   ├── supabase/      # Supabase client setup
│   └── context/       # React Context providers
├── types/             # TypeScript type definitions
├── supabase/          # Database schema and migrations
└── public/            # Static assets
```

## Conventions

### Code Style

- **Variables/Functions**: `camelCase`
- **Components**: PascalCase (React convention)
- **CSS Classes**: `kebab-case`
- **File Names**: `kebab-case.tsx` for components, `kebab-case.ts` for utilities
- **API Routes**: `/api/resource-name` (REST conventions)

### Best Practices

- ✅ Prefer explicit over clever code
- ✅ Always handle errors (no silent failures)
- ✅ Use TypeScript types everywhere
- ✅ Test files live next to source: `Button.tsx` → `Button.test.tsx`
- ✅ Never hardcode secrets — use environment variables
- ✅ Named exports (no default exports)

### Rules

- Never commit directly to `main` — always use feature branches
- Never hardcode credentials or API keys
- Always handle errors explicitly
- Readable code beats compact code

## Testing

Tests use **Vitest** + **React Testing Library**.

```bash
# Run all tests
npm test

# Run with UI
npm test:ui

# Run specific test
npm test -- Button.test.tsx
```

Test files mirror source structure:
- Source: `/components/KanbanCard.tsx`
- Test: `/components/KanbanCard.test.tsx`

## Environment Variables

Create `.env.local` in the root directory:

```env
# Supabase (get from https://supabase.com/dashboard)
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_anon_key
DATABASE_URL=your_connection_string
```

**Never commit `.env.local`** — it's in `.gitignore`.

## Database

### Setup

1. Create a new Supabase project at https://supabase.com
2. Copy your project URL and anon key to `.env.local`
3. Run the migration in the Supabase dashboard (SQL Editor):
   - Copy contents of `supabase/migrations/001_initial_schema.sql`
   - Paste into Supabase SQL Editor and execute

### Schema

The `job_applications` table stores:
- `id` (UUID, primary key)
- `user_id` (UUID, foreign key to auth.users)
- `company` (text, required)
- `role` (text, required)
- `status` (enum: applied | interview | offer | rejected)
- `url` (text, optional)
- `notes` (text, optional)
- `applied_at` (date, optional)
- `created_at`, `updated_at` (timestamps)

Row Level Security ensures users only see their own applications.

## Development Workflow

1. Create a feature branch: `git checkout -b feature/kanban-board`
2. Make changes and test locally
3. Run tests: `npm test`
4. Type check: `npm run build`
5. Commit with clear message
6. Create a pull request (never merge to main yourself)

## Deployment

### Vercel (Recommended)

1. Push code to GitHub
2. Connect repo to Vercel (automatic Next.js detection)
3. Add environment variables in Vercel dashboard
4. Deploy: `vercel --prod`

## Troubleshooting

### Dev server won't start

```bash
# Clear Next.js cache
rm -rf .next

# Reinstall dependencies
rm -rf node_modules package-lock.json
npm install

# Try again
npm run dev
```

### Supabase connection errors

- Verify `.env.local` has correct URL and key
- Check that your IP is not blocked (Supabase dashboard → Network settings)
- Ensure Row Level Security policies are correct

### Tests failing

```bash
# Clear vitest cache
rm -rf node_modules/.vitest

# Run tests with debug output
npm test -- --reporter=verbose
```
