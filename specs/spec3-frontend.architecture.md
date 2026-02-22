# Spec 3: Frontend Application & Integration - Architecture

## 1. System Architecture Overview

```
┌─────────────────────────────────────────────────────────┐
│                    User Browser                          │
│              (http://localhost:3000)                     │
└────────────────────┬────────────────────────────────────┘
                     │ HTTPS/HTTP
                     ▼
┌─────────────────────────────────────────────────────────┐
│               Next.js Application                        │
│                  Frontend Layer                          │
│  ┌─────────────────────────────────────────────────┐    │
│  │              App Router                          │    │
│  │  - / (Landing)                                   │    │
│  │  - /signup                                       │    │
│  │  - /signin                                       │    │
│  │  - /dashboard (Protected)                        │    │
│  └─────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────┐    │
│  │              React Components                    │    │
│  │  - Pages (Server/Client Components)              │    │
│  │  - Forms                                         │    │
│  │  - UI Components                                 │    │
│  └─────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────┐    │
│  │              API Client Layer                    │    │
│  │  - Axios instance                                │    │
│  │  - Request/Response interceptors                 │    │
│  │  - Token management                              │    │
│  └─────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────┐    │
│  │              State Management                    │    │
│  │  - localStorage (Token)                          │    │
│  │  - React State (Component state)                 │    │
│  └─────────────────────────────────────────────────┘    │
└────────────────────┬────────────────────────────────────┘
                     │ HTTP + JWT Token
                     ▼
┌─────────────────────────────────────────────────────────┐
│              Backend API (Spec 1 & 2)                    │
│             (http://localhost:8000)                      │
│         FastAPI + JWT Auth + PostgreSQL                  │
└─────────────────────────────────────────────────────────┘
```

---

## 2. Application Structure

### 2.1 Directory Layout
```
frontend/
├── app/                    # Next.js App Router
│   ├── layout.tsx          # Root layout
│   ├── page.tsx            # Landing page (/)
│   ├── globals.css         # Global styles
│   ├── favicon.ico
│   ├── signup/
│   │   └── page.tsx        # Signup page
│   ├── signin/
│   │   └── page.tsx        # Signin page
│   └── dashboard/
│       └── page.tsx        # Dashboard page (protected)
├── components/             # Reusable UI components
│   ├── Navbar.tsx
│   ├── TaskCard.tsx
│   ├── TaskForm.tsx
│   └── ...
├── lib/                    # Utilities and API
│   ├── api.ts              # Axios configuration
│   └── types.ts            # TypeScript types
├── public/                 # Static assets
├── .env.local              # Environment variables
├── next.config.js          # Next.js configuration
├── tailwind.config.js      # Tailwind configuration
├── tsconfig.json           # TypeScript configuration
├── postcss.config.js       # PostCSS configuration
└── package.json            # Dependencies
```

---

## 3. Component Architecture

### 3.1 Page Components

#### 3.1.1 Landing Page (app/page.tsx)
**Responsibilities:**
- Check authentication status
- Redirect to dashboard if authenticated
- Redirect to signin if not authenticated
- Display loading state during redirect

**Implementation:**
```typescript
'use client';
export default function Home() {
  const router = useRouter();
  
  useEffect(() => {
    const token = localStorage.getItem('token');
    if (token) {
      router.push('/dashboard');
    } else {
      router.push('/signin');
    }
  }, [router]);
  
  return <LoadingScreen />;
}
```

#### 3.1.2 Signup Page (app/signup/page.tsx)
**Responsibilities:**
- Display signup form
- Validate email and password
- Call authAPI.signup()
- Auto-login on success
- Display error messages
- Link to signin page

**State:**
- email: string
- password: string
- error: string | null
- loading: boolean

#### 3.1.3 Signin Page (app/signin/page.tsx)
**Responsibilities:**
- Display signin form
- Call authAPI.signin()
- Store token in localStorage
- Redirect to dashboard on success
- Display error messages
- Link to signup page

**State:**
- email: string
- password: string
- error: string | null
- loading: boolean

#### 3.1.4 Dashboard Page (app/dashboard/page.tsx)
**Responsibilities:**
- Fetch and display user's tasks
- Provide task CRUD operations
- Handle logout
- Show loading states
- Display task status with color coding

**State:**
- tasks: Task[]
- loading: boolean
- showForm: boolean
- editingTask: string | null
- title: string
- description: string
- status: string

### 3.2 API Client (lib/api.ts)

**Responsibilities:**
- Configure Axios instance
- Add JWT token to requests
- Handle 401 errors
- Provide API functions

**Structure:**
```typescript
// Axios instance
const api = axios.create({
  baseURL: API_URL,
  headers: { 'Content-Type': 'application/json' }
});

// Request interceptor
api.interceptors.request.use(config => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Response interceptor
api.interceptors.response.use(
  response => response,
  error => {
    if (error.response?.status === 401) {
      localStorage.removeItem('token');
      window.location.href = '/signin';
    }
    return Promise.reject(error);
  }
);

// API functions
export const authAPI = {
  signup: (email, password) => api.post('/api/auth/signup', { email, password }),
  signin: (email, password) => api.post('/api/auth/signin', { email, password })
};

export const tasksAPI = {
  getAll: () => api.get('/api/tasks'),
  create: (data) => api.post('/api/tasks', data),
  update: (id, data) => api.put(`/api/tasks/${id}`, data),
  delete: (id) => api.delete(`/api/tasks/${id}`)
};
```

### 3.3 Type Definitions (lib/types.ts)

```typescript
export interface User {
  id: string;
  email: string;
  created_at: string;
}

export interface Task {
  id: string;
  user_id: string;
  title: string;
  description: string | null;
  status: string;
  created_at: string;
  updated_at: string;
}

export interface Token {
  access_token: string;
  token_type: string;
}
```

---

## 4. Data Flow

### 4.1 Signup Flow
```
User fills signup form
        │
        ▼
┌───────────────────┐
│  Validate Input   │
│  - Email format   │
│  - Password len   │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Call authAPI     │
│  .signup()        │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Backend creates  │
│  user & returns   │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Auto-signin      │
│  Call signin API  │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Store token in   │
│  localStorage     │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Redirect to      │
│  /dashboard       │
└───────────────────┘
```

### 4.2 Task Management Flow
```
User on Dashboard
        │
        ▼
┌───────────────────┐
│  Fetch tasks      │
│  (useEffect)      │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Display tasks    │
│  in list          │
└─────────┬─────────┘
          │
    ┌─────┴─────┐
    │           │
    ▼           ▼
┌───────┐   ┌──────────┐
│ Edit  │   │  Delete  │
│ Task  │   │  Task    │
└───┬───┘   └────┬─────┘
    │            │
    ▼            ▼
┌───────────┐  ┌──────────┐
│ Show Form │  │ Confirm  │
│ Prefilled │  │  Delete  │
└─────┬─────┘  └────┬─────┘
      │             │
      ▼             ▼
┌───────────┐    ┌──────────┐
│ Submit    │    │ Call     │
│ Update    │    │ delete() │
└─────┬─────┘    └────┬─────┘
      │               │
      ▼               ▼
┌───────────┐    ┌──────────┐
│ Refresh   │    │ Refresh  │
│ List      │    │ List     │
└───────────┘    └──────────┘
```

### 4.3 Authentication Flow
```
┌─────────────────┐
│  Page Load      │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│  Check token in │
│  localStorage   │
└────────┬────────┘
         │
    ┌────┴────┐
    │         │
    ▼         ▼
┌───────┐ ┌──────────┐
│ Has   │ │ No Token │
│ Token │ │          │
└───┬───┘ └────┬─────┘
    │          │
    │          ▼
    │    ┌───────────┐
    │    │ Redirect  │
    │    │ to Signin │
    │    └───────────┘
    ▼
┌─────────────────┐
│ API Request     │
│ + Auth Header   │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ Backend         │
│ Validates Token │
└────────┬────────┘
         │
    ┌────┴────┐
    │         │
    ▼         ▼
┌───────┐ ┌──────────┐
│ Valid │ │ Invalid  │
│       │ │ /Expired │
└───┬───┘ └────┬─────┘
    │          │
    │          ▼
    │    ┌───────────┐
    │    │ 401       │
    │    │ Redirect  │
    │    └───────────┘
    ▼
┌─────────────────┐
│ Return Data     │
│ Update UI       │
└─────────────────┘
```

---

## 5. Styling Architecture

### 5.1 Tailwind CSS Configuration
```javascript
// tailwind.config.js
module.exports = {
  content: [
    './pages/**/*.{js,ts,jsx,tsx,mdx}',
    './components/**/*.{js,ts,jsx,tsx,mdx}',
    './app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      colors: {
        // Custom colors if needed
      },
    },
  },
  plugins: [],
}
```

### 5.2 Status Color Coding
```typescript
const getStatusColor = (status: string) => {
  switch (status) {
    case 'completed':
      return 'bg-green-100 text-green-800';
    case 'in_progress':
      return 'bg-yellow-100 text-yellow-800';
    default:
      return 'bg-gray-100 text-gray-800';
  }
};
```

### 5.3 Responsive Design
```typescript
// Mobile-first approach
<div className="
  w-full                    /* Mobile default */
  sm:max-w-md              /* Small devices */
  md:max-w-lg              /* Medium devices */
  lg:max-w-2xl             /* Large devices */
">
```

---

## 6. State Management

### 6.1 LocalStorage
```typescript
// Token storage
localStorage.setItem('token', access_token);
localStorage.getItem('token');
localStorage.removeItem('token');

// Optional: User data
localStorage.setItem('user', JSON.stringify({ id, email }));
```

### 6.2 Component State
```typescript
// Using React useState
const [tasks, setTasks] = useState<Task[]>([]);
const [loading, setLoading] = useState(true);
const [error, setError] = useState<string | null>(null);
const [showForm, setShowForm] = useState(false);
```

### 6.3 Form State
```typescript
const [formData, setFormData] = useState({
  title: '',
  description: '',
  status: 'pending'
});
```

---

## 7. Error Handling

### 7.1 API Errors
```typescript
try {
  const response = await tasksAPI.create(taskData);
} catch (err: any) {
  const errorMessage = err.response?.data?.detail || 'Something went wrong';
  setError(errorMessage);
}
```

### 7.2 401 Handling
```typescript
// Axios interceptor
api.interceptors.response.use(
  response => response,
  error => {
    if (error.response?.status === 401) {
      localStorage.removeItem('token');
      window.location.href = '/signin';
    }
    return Promise.reject(error);
  }
);
```

### 7.3 Form Validation
```typescript
// HTML5 validation
<input
  type="email"
  required
  minLength={8}
/>

// Custom validation
if (!email.includes('@')) {
  setError('Invalid email format');
  return;
}
```

---

## 8. Configuration

### 8.1 Environment Variables
```bash
# .env.local
NEXT_PUBLIC_API_URL=http://localhost:8000
```

### 8.2 Next.js Configuration
```javascript
// next.config.js
/** @type {import('next').NextConfig} */
const nextConfig = {
  reactStrictMode: true,
}

module.exports = nextConfig
```

### 8.3 TypeScript Configuration
```json
{
  "compilerOptions": {
    "target": "ES2020",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": true,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "preserve",
    "incremental": true,
    "plugins": [{ "name": "next" }],
    "paths": {
      "@/*": ["./*"]
    }
  }
}
```

---

## 9. Security Considerations

### 9.1 Token Storage
- JWT stored in localStorage
- Accessible only on client-side
- Cleared on logout
- Cleared on 401 errors

### 9.2 XSS Prevention
- React escapes output by default
- No dangerouslySetInnerHTML used
- Input validation on all forms

### 9.3 CSRF Protection
- JWT in Authorization header (not cookies)
- CORS configured on backend

---

## 10. Performance Optimization

### 10.1 Code Splitting
- Next.js automatic code splitting
- Pages loaded on demand

### 10.2 Image Optimization
- Use Next.js Image component (if images added)
- Lazy loading

### 10.3 API Caching
- React Query could be added for caching
- Currently using manual state management

---

## 11. Testing Strategy

### 11.1 Manual Testing Checklist
- [ ] All pages render correctly
- [ ] Forms validate input
- [ ] API calls succeed
- [ ] Token expiry handled
- [ ] Responsive design works

### 11.2 Future Automated Testing
- Unit tests with Jest
- Component tests with React Testing Library
- E2E tests with Playwright/Cypress

---

## Version History
| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2024-02-21 | Team | Initial architecture |
