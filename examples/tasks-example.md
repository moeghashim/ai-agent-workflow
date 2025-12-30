# Tasks: User Authentication

**Source PRD:** `/docs/prds/prd-auth.md`
**Created:** December 2024
**Status:** 🟡 In Progress

---

## Progress

| Phase | Tasks | Done | Status |
|-------|-------|------|--------|
| Setup | 3 | 3 | ✅ |
| Data | 2 | 2 | ✅ |
| API | 4 | 2 | 🟡 |
| UI | 4 | 0 | ⬜ |
| Testing | 2 | 0 | ⬜ |

---

## Phase 1: Setup

### 1.1 - Install NextAuth dependencies
**Estimate:** 10 min

**Description:**
Install NextAuth.js and related packages for authentication.

**Steps:**
1. Install next-auth and @auth/prisma-adapter
2. Install bcryptjs for password hashing
3. Verify packages in package.json

**Verification:**
- [x] Packages installed
- [x] No version conflicts

**Files:**
- `package.json`

**Status:** [x] Complete

---

### 1.2 - Configure environment variables
**Estimate:** 10 min

**Description:**
Set up required environment variables for auth providers.

**Steps:**
1. Add NEXTAUTH_SECRET
2. Add NEXTAUTH_URL
3. Add Google OAuth credentials
4. Update .env.example

**Verification:**
- [x] .env.local has all required vars
- [x] .env.example updated (no secrets)

**Files:**
- `.env.local`
- `.env.example`

**Status:** [x] Complete

---

### 1.3 - Create NextAuth configuration
**Estimate:** 20 min

**Description:**
Set up the core NextAuth configuration with providers.

**Steps:**
1. Create auth.ts config file
2. Configure Google provider
3. Configure Credentials provider
4. Set up Prisma adapter

**Verification:**
- [x] Config file created
- [x] TypeScript compiles

**Files:**
- `src/lib/auth.ts`

**Status:** [x] Complete

---

## Phase 2: Data Layer

### 2.1 - Add User model to Prisma schema
**Estimate:** 15 min

**Description:**
Define the User model and related auth tables in Prisma.

**Steps:**
1. Add User model with required fields
2. Add Account model for OAuth
3. Add Session model
4. Run prisma db push

**Verification:**
- [x] Schema valid
- [x] Migration successful
- [x] Prisma client generated

**Files:**
- `prisma/schema.prisma`

**Status:** [x] Complete

---

### 2.2 - Create user service functions
**Estimate:** 20 min

**Description:**
Create service functions for user operations.

**Steps:**
1. Create getUserByEmail function
2. Create createUser function
3. Create verifyPassword function

**Verification:**
- [x] Functions exported
- [x] Types correct

**Files:**
- `src/services/user.ts`

**Status:** [x] Complete

---

## Phase 3: API Layer

### 3.1 - Create auth API route
**Estimate:** 15 min

**Description:**
Set up the NextAuth API route handler.

**Steps:**
1. Create route.ts in app/api/auth/[...nextauth]
2. Export GET and POST handlers
3. Test auth endpoints respond

**Verification:**
- [x] /api/auth/providers returns data
- [x] No console errors

**Files:**
- `src/app/api/auth/[...nextauth]/route.ts`

**Status:** [x] Complete

---

### 3.2 - Create signup API route
**Estimate:** 25 min

**Description:**
Create endpoint for email/password registration.

**Steps:**
1. Create POST handler
2. Validate input (email, password)
3. Check for existing user
4. Hash password and create user
5. Return success response

**Verification:**
- [x] Endpoint creates user
- [x] Validates input
- [x] Returns proper errors

**Files:**
- `src/app/api/auth/signup/route.ts`

**Status:** [x] Complete

---

### 3.3 - Add session middleware
**Estimate:** 20 min

**Description:**
Create middleware to protect routes.

**Steps:**
1. Create middleware.ts
2. Define protected route patterns
3. Redirect unauthenticated users

**Verification:**
- [ ] Protected routes redirect
- [ ] Public routes accessible

**Files:**
- `src/middleware.ts`

**Status:** [ ] Not Started

---

### 3.4 - Create session hook
**Estimate:** 15 min

**Description:**
Create useSession hook wrapper for client components.

**Steps:**
1. Create SessionProvider wrapper
2. Add to root layout
3. Create useCurrentUser hook

**Verification:**
- [ ] Session available in client components
- [ ] Hook returns user data

**Files:**
- `src/components/providers/session-provider.tsx`
- `src/hooks/use-current-user.ts`

**Status:** [ ] Not Started

---

## Phase 4: UI

### 4.1 - Create login page
**Estimate:** 30 min

**Status:** [ ] Not Started

---

### 4.2 - Create signup page
**Estimate:** 30 min

**Status:** [ ] Not Started

---

### 4.3 - Create user menu component
**Estimate:** 20 min

**Status:** [ ] Not Started

---

### 4.4 - Add auth buttons to header
**Estimate:** 15 min

**Status:** [ ] Not Started

---

## Phase 5: Testing

### 5.1 - Write auth API tests
**Estimate:** 30 min

**Status:** [ ] Not Started

---

### 5.2 - Manual testing and documentation
**Estimate:** 20 min

**Status:** [ ] Not Started

---

## Completion Checklist

- [ ] All tasks complete
- [ ] `pnpm lint` passes
- [ ] `pnpm typecheck` passes
- [ ] `pnpm build` succeeds
- [ ] Auth flow tested end-to-end
- [ ] README updated

---

## Notes

### Dec 15
Decided to use NextAuth v5 (Auth.js) for better App Router support.

### Dec 16
Google OAuth working. Moving to credentials provider next.
