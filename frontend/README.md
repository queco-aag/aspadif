# Sports Club Management - Frontend

This directory contains the React-based frontend application for the Sports Club Management System.

## 📁 Structure

```
frontend/
└── sportsclub-frontend/    # Main React application
    ├── public/             # Static files
    ├── src/                # Source code
    │   ├── components/     # Reusable UI components
    │   ├── pages/          # Page components
    │   ├── services/       # API services
    │   ├── store/          # State management
    │   └── utils/          # Utility functions
    ├── package.json        # Dependencies
    └── README.md          # Detailed documentation
```

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- npm or yarn

### Installation

```bash
cd sportsclub-frontend
npm install
npm start
```

Application will open at http://localhost:3000

## 📚 Documentation

For detailed documentation, see [sportsclub-frontend/README.md](./sportsclub-frontend/README.md)

## 🎨 Technology Stack

- **React 18** - UI library
- **PrimeReact** - Component library
- **React Router** - Routing
- **Axios** - HTTP client
- **Zustand** - State management
- **Formik + Yup** - Form handling and validation

## 🔌 API Integration

The frontend connects to the backend API Gateway at `http://localhost:8080`.

All API calls are automatically proxied via the configuration in `package.json`.

## 📖 Available Scripts

- `npm start` - Start development server
- `npm build` - Build for production
- `npm test` - Run tests
- `npm run lint` - Lint code
- `npm run format` - Format code with Prettier

## 🐳 Docker

Build and run with Docker:

```bash
# Build
docker build -t sportsclub-frontend .

# Run
docker run -p 3000:80 sportsclub-frontend
```

## 📄 License

Copyright © 2025 Sports Club Management System
