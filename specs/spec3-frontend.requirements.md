# Spec 3: Frontend Application & Integration - Requirements

## Overview
This specification defines the frontend application implementation for the Todo Full Stack Web Application, including Next.js setup, user interface components, authentication flows, and full-stack integration.

---

## 1. Functional Requirements

### 1.1 Project Setup
- **FR-3.1**: System shall use Next.js 14 with App Router
- **FR-3.2**: System shall use TypeScript for type safety
- **FR-3.3**: System shall use Tailwind CSS for styling
- **FR-3.4**: System shall use ESLint for code quality
- **FR-3.5**: System shall configure path aliases (@/lib, @/components)

### 1.2 Landing Page
- **FR-3.6**: System shall display a landing page at root (/)
- **FR-3.7**: Landing page shall redirect authenticated users to dashboard
- **FR-3.8**: Landing page shall redirect unauthenticated users to signin
- **FR-3.9**: Landing page shall display app title and branding

### 1.3 Signup Page
- **FR-3.10**: System shall provide signup page at /signup
- **FR-3.11**: Signup form shall have email input field
- **FR-3.12**: Signup form shall have password input field (min 8 chars)
- **FR-3.13**: System shall validate email format
- **FR-3.14**: System shall validate password length
- **FR-3.15**: System shall display error messages for failed signup
- **FR-3.16**: System shall auto-login after successful signup
- **FR-3.17**: Signup page shall have link to signin page

### 1.4 Signin Page
- **FR-3.18**: System shall provide signin page at /signin
- **FR-3.19**: Signin form shall have email input field
- **FR-3.20**: Signin form shall have password input field
- **FR-3.21**: System shall display error messages for failed signin
- **FR-3.22**: System shall redirect to dashboard after successful signin
- **FR-3.23**: Signin page shall have link to signup page

### 1.5 Dashboard Page
- **FR-3.24**: System shall provide dashboard at /dashboard (protected)
- **FR-3.25**: Dashboard shall display welcome message
- **FR-3.26**: Dashboard shall list all user's tasks
- **FR-3.27**: Dashboard shall have logout button
- **FR-3.28**: Dashboard shall have "Add Task" button
- **FR-3.29**: System shall provide task creation form
- **FR-3.30**: System shall provide task edit functionality
- **FR-3.31**: System shall provide task delete functionality (with confirmation)
- **FR-3.32**: Task form shall include title, description, and status fields
- **FR-3.33**: System shall display task status with color coding

### 1.6 API Integration
- **FR-3.34**: System shall use Axios for HTTP requests
- **FR-3.35**: System shall configure API base URL from environment
- **FR-3.36**: System shall attach JWT token to all API requests
- **FR-3.37**: System shall handle 401 errors by redirecting to signin
- **FR-3.38**: System shall provide auth API functions (signup, signin)
- **FR-3.39**: System shall provide tasks API functions (CRUD)

### 1.7 Token Management
- **FR-3.40**: System shall store JWT token in localStorage
- **FR-3.41**: System shall retrieve token for API requests
- **FR-3.42**: System shall remove token on logout
- **FR-3.43**: System shall redirect to signin when token is invalid

### 1.8 Navigation & Routing
- **FR-3.44**: System shall use Next.js App Router for navigation
- **FR-3.45**: System shall redirect based on authentication state
- **FR-3.46**: System shall protect dashboard route

---

## 2. Non-Functional Requirements

### 2.1 Performance
- **NFR-3.1**: Initial page load shall be under 3 seconds
- **NFR-3.2**: API calls shall show loading states
- **NFR-3.3**: System shall use React Server Components where appropriate

### 2.2 Usability
- **NFR-3.4**: Forms shall provide clear error messages
- **NFR-3.5**: Buttons shall have hover and disabled states
- **NFR-3.6**: System shall be responsive on mobile devices
- **NFR-3.7**: System shall use consistent color scheme

### 2.3 Maintainability
- **NFR-3.8**: Code shall be written in TypeScript
- **NFR-3.9**: Components shall be modular and reusable
- **NFR-3.10**: API calls shall be centralized in lib/api.ts

### 2.4 Accessibility
- **NFR-3.11**: Forms shall have proper labels
- **NFR-3.12**: Buttons shall be keyboard accessible
- **NFR-3.13**: Color contrast shall meet WCAG standards

---

## 3. Technical Constraints

### 3.1 Technology Stack
- **TC-3.1**: Frontend must be built with Next.js 14+
- **TC-3.2**: Must use App Router (not Pages Router)
- **TC-3.3**: Must use TypeScript
- **TC-3.4**: Must use Tailwind CSS for styling
- **TC-3.5**: Must use Axios for HTTP requests

### 3.2 Configuration
- **TC-3.6**: API URL must be configurable via environment variables
- **TC-3.7**: Must use NEXT_PUBLIC_ prefix for client-side env vars

### 3.3 Browser Support
- **TC-3.8**: Must support modern browsers (Chrome, Firefox, Safari, Edge)
- **TC-3.9**: Must support localStorage API

---

## 4. Dependencies

### 4.1 NPM Packages
```json
{
  "dependencies": {
    "next": "14.1.0",
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "axios": "^1.6.5"
  },
  "devDependencies": {
    "@types/node": "^20.11.5",
    "@types/react": "^18.2.48",
    "@types/react-dom": "^18.2.18",
    "typescript": "^5.3.3",
    "tailwindcss": "^3.4.1",
    "postcss": "^8.4.33",
    "autoprefixer": "^10.4.17",
    "eslint": "^8.56.0",
    "eslint-config-next": "14.1.0"
  }
}
```

### 4.2 Prerequisites
- Spec 1: Backend Core (completed)
- Spec 2: Authentication (completed)
- Backend API running on localhost:8000

---

## 5. User Interface Requirements

### 5.1 Landing Page
- Clean, minimal design
- App title and tagline
- Call-to-action button

### 5.2 Auth Pages (Signup/Signin)
- Centered card layout
- Clear form labels
- Error message display
- Link to alternate auth page

### 5.3 Dashboard
- Navbar with app title and logout
- Task list with cards
- Add/Edit task form modal or section
- Status badges with colors:
  - pending: gray
  - in_progress: yellow
  - completed: green

### 5.4 Responsive Design
- Mobile-first approach
- Breakpoints: sm (640px), md (768px), lg (1024px)
- Touch-friendly buttons and inputs

---

## 6. API Contracts

### 6.1 Auth API
```typescript
authAPI.signup(email: string, password: string): Promise<UserResponse>
authAPI.signin(email: string, password: string): Promise<TokenResponse>
```

### 6.2 Tasks API
```typescript
tasksAPI.getAll(): Promise<Task[]>
tasksAPI.getById(id: string): Promise<Task>
tasksAPI.create(data: TaskCreate): Promise<Task>
tasksAPI.update(id: string, data: TaskUpdate): Promise<Task>
tasksAPI.delete(id: string): Promise<void>
```

### 6.3 Axios Configuration
```typescript
const api = axios.create({
  baseURL: 'http://localhost:8000',
  headers: { 'Content-Type': 'application/json' }
});

// Request interceptor: Add token
api.interceptors.request.use(config => {
  const token = localStorage.getItem('token');
  if (token) {
    config.headers.Authorization = `Bearer ${token}`;
  }
  return config;
});

// Response interceptor: Handle 401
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

---

## 7. Acceptance Criteria

### Spec 3 Complete When:
- [ ] Next.js project initialized and running
- [ ] Landing page redirects correctly
- [ ] Signup page creates accounts
- [ ] Signin page authenticates users
- [ ] Dashboard shows user's tasks
- [ ] Can create tasks from UI
- [ ] Can edit tasks from UI
- [ ] Can delete tasks from UI
- [ ] Logout clears token and redirects
- [ ] Design is responsive on mobile
- [ ] No console errors

---

## 8. Testing Requirements

### 8.1 Manual Testing
- [ ] All pages render correctly
- [ ] Forms validate input
- [ ] API calls succeed with valid token
- [ ] Token expiry redirects to signin
- [ ] Responsive on mobile devices

### 8.2 User Flow Testing
- [ ] Signup → Dashboard flow works
- [ ] Signin → Dashboard flow works
- [ ] Logout → Signin flow works
- [ ] Create → Read → Update → Delete flow works

### 8.3 Error Handling
- [ ] Invalid email format shows error
- [ ] Weak password shows error
- [ ] Wrong credentials shows error
- [ ] Network errors are handled
- [ ] 401 errors redirect to signin

---

## Version History
| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2024-02-21 | Team | Initial specification |
