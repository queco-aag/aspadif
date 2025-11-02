# Sports Club Management - Frontend

React-based frontend application with PrimeReact components for the Sports Club Management System.

## 🚀 Getting Started with Visual Studio Code

### Prerequisites
- Node.js 18+ (LTS recommended)
- npm or yarn
- Visual Studio Code

### Installation

1. **Open VS Code**
   - Open the `frontend/sportsclub-frontend` directory in VS Code
   - Or use `File > Open Folder` and select this directory

2. **Install Dependencies**
   ```bash
   npm install
   # or
   yarn install
   ```

3. **Start Development Server**
   ```bash
   npm start
   # or
   yarn start
   ```

4. **Open in Browser**
   - Application will automatically open at http://localhost:3000
   - API calls are proxied to http://localhost:8080 (API Gateway)

## 📁 Project Structure

```
sportsclub-frontend/
├── public/                 # Static files
│   ├── index.html         # HTML template
│   └── manifest.json      # PWA manifest
├── src/
│   ├── components/        # Reusable components
│   │   └── Layout.js      # Main layout with navigation
│   ├── pages/             # Page components
│   │   ├── Dashboard.js   # Dashboard page
│   │   ├── Login.js       # Login page
│   │   └── ...            # Other pages (to be implemented)
│   ├── services/          # API service calls
│   ├── store/             # State management (Zustand)
│   ├── utils/             # Utility functions
│   ├── assets/            # Images, icons, etc.
│   ├── styles/            # Global styles
│   ├── App.js             # Main application component
│   ├── App.css            # Application styles
│   ├── index.js           # Entry point
│   └── index.css          # Global CSS
├── package.json           # Dependencies and scripts
└── README.md             # This file
```

## 🎨 UI Components (PrimeReact)

This project uses PrimeReact for UI components:

- **Layout**: Menubar, Avatar, Badge
- **Forms**: InputText, Password, Dropdown, Button
- **Data**: DataTable, Chart, Calendar
- **Overlay**: Dialog, Toast, Sidebar
- **Messages**: Message, Toast notifications
- **Navigation**: Menu, TabMenu, Steps

[PrimeReact Documentation](https://primereact.org/)

## 📄 Available Scripts

### `npm start`
Runs the app in development mode at http://localhost:3000

### `npm test`
Launches the test runner in interactive watch mode

### `npm run build`
Builds the app for production to the `build` folder

### `npm run lint`
Runs ESLint to check code quality

### `npm run format`
Formats code using Prettier

## 🔌 API Integration

API calls are made to the backend through the API Gateway at `http://localhost:8080`.

The proxy is configured in `package.json`:
```json
"proxy": "http://localhost:8080"
```

### Example API Service

```javascript
// src/services/personService.js
import axios from 'axios';

const API_URL = '/api/persons';

export const personService = {
  getAll: () => axios.get(API_URL),
  getById: (id) => axios.get(`${API_URL}/${id}`),
  create: (data) => axios.post(API_URL, data),
  update: (id, data) => axios.put(`${API_URL}/${id}`, data),
  delete: (id) => axios.delete(`${API_URL}/${id}`)
};
```

## 🎯 Pages to Implement

### Phase 1 - Core Management
- [x] Dashboard
- [x] Login
- [ ] Person Management (List, Create, Edit)
- [ ] Sports Management
- [ ] Court Management
- [ ] Club Management

### Phase 2 - Operations
- [ ] Reservations (Calendar view, List, Create)
- [ ] Courses (List, Enrollment, Attendance)
- [ ] Tournaments (Bracket view, Registration)
- [ ] Events (Calendar, Registration)

### Phase 3 - Advanced
- [ ] Reports and Analytics
- [ ] User Profile
- [ ] Settings
- [ ] Notifications

## 🔐 Authentication

The application uses JWT tokens for authentication:

1. User logs in with email, password, and role
2. Backend returns JWT token
3. Token is stored in localStorage
4. Token is sent with each API request in Authorization header

```javascript
// Example: Setting up axios interceptor
axios.interceptors.request.use(
  config => {
    const token = localStorage.getItem('token');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  },
  error => Promise.reject(error)
);
```

## 🎨 Theming

PrimeReact themes can be changed by importing different theme CSS:

```javascript
// Available themes:
import 'primereact/resources/themes/lara-light-blue/theme.css';
import 'primereact/resources/themes/lara-dark-blue/theme.css';
import 'primereact/resources/themes/md-light-indigo/theme.css';
// ... and many more
```

## 📱 Responsive Design

The application uses PrimeFlex (CSS utility library) for responsive design:

```jsx
<div className="grid">
  <div className="col-12 md:col-6 lg:col-3">
    {/* Content */}
  </div>
</div>
```

## 🧪 Testing

### Unit Tests
```bash
npm test
```

### Component Tests
```javascript
import { render, screen } from '@testing-library/react';
import Dashboard from './pages/Dashboard';

test('renders dashboard', () => {
  render(<Dashboard />);
  const heading = screen.getByText(/Dashboard/i);
  expect(heading).toBeInTheDocument();
});
```

## 🔧 VS Code Extensions

Recommended extensions for development:

- **ES7+ React/Redux/React-Native snippets** - Code snippets
- **ESLint** - Code linting
- **Prettier** - Code formatting
- **Auto Rename Tag** - HTML tag renaming
- **Path Intellisense** - Path autocomplete
- **GitLens** - Git integration

## 📚 Resources

- [React Documentation](https://react.dev/)
- [PrimeReact Documentation](https://primereact.org/)
- [React Router Documentation](https://reactrouter.com/)
- [Axios Documentation](https://axios-http.com/)
- [Formik Documentation](https://formik.org/)

## 🐛 Troubleshooting

### Port already in use
```bash
# Kill process on port 3000
npx kill-port 3000
# Or use a different port
PORT=3001 npm start
```

### Module not found
```bash
# Clear cache and reinstall
rm -rf node_modules package-lock.json
npm install
```

### API calls failing
- Verify API Gateway is running at http://localhost:8080
- Check backend services are registered with Eureka
- Review browser console for error messages
- Check network tab in browser DevTools

## 🤝 Contributing

1. Create feature branch
2. Make changes following React best practices
3. Add tests for new components
4. Run `npm run lint` and fix any issues
5. Run `npm test` and ensure all tests pass
6. Create pull request

## 📄 License

Copyright © 2025 Sports Club Management System
