# Frontend Builder Skill

## Purpose
Provides instructions for building Next.js frontend with modern UI and best practices.

## Instructions

### Project Structure
```
frontend/
├── app/                 # App Router
│   ├── layout.tsx
│   ├── page.tsx
│   ├── signup/
│   │   └── page.tsx
│   ├── signin/
│   │   └── page.tsx
│   └── dashboard/
│       └── page.tsx
├── components/          # Reusable components
│   ├── ui/
│   ├── TaskList.tsx
│   ├── TaskItem.tsx
│   ├── TaskForm.tsx
│   ├── AuthForm.tsx
│   └── Navbar.tsx
├── lib/                 # Utilities
│   ├── api.ts
│   └── utils.ts
├── hooks/               # Custom hooks
│   └── useAuth.ts
└── types/               # TypeScript types
    └── index.ts
```

### UI Components

#### TaskList Component
- Display all tasks in a list
- Show loading state while fetching
- Show empty state when no tasks
- Pull-to-refresh functionality

#### TaskItem Component
- Display single task details
- Show task status with color coding
- Edit and Delete buttons
- Optimistic updates

#### TaskForm Component
- Create new task
- Edit existing task
- Form validation with Zod
- Success/Error feedback

#### AuthForm Component
- Signup form with validation
- Signin form
- Password visibility toggle
- Error messages display

#### Navbar Component
- App logo/title
- Navigation links
- User logout button
- Responsive design

### Styling Guidelines
- Use Tailwind CSS for styling
- Follow mobile-first approach
- Use consistent color scheme
- Implement dark mode support

### State Management
- Use React Query for server state
- Use localStorage for tokens
- Implement optimistic updates
- Handle loading/error states

### API Integration
- Create axios/fetch client
- Add auth token to requests
- Handle 401 errors (redirect to signin)
- Implement retry logic

### Form Validation
- Use Zod for schema validation
- Show inline error messages
- Disable submit during loading
- Clear form on success
