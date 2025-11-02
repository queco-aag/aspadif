import React from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate } from 'react-router-dom';
import './App.css';

// Components
import Layout from './components/Layout';
import Dashboard from './pages/Dashboard';
import Login from './pages/Login';

// Page placeholders - to be implemented
const PersonManagement = () => <div className="p-4"><h2>Person Management</h2><p>Coming soon...</p></div>;
const SportsManagement = () => <div className="p-4"><h2>Sports Management</h2><p>Coming soon...</p></div>;
const CourtManagement = () => <div className="p-4"><h2>Court Management</h2><p>Coming soon...</p></div>;
const ClubManagement = () => <div className="p-4"><h2>Club Management</h2><p>Coming soon...</p></div>;
const Reservations = () => <div className="p-4"><h2>Reservations</h2><p>Coming soon...</p></div>;
const Courses = () => <div className="p-4"><h2>Courses</h2><p>Coming soon...</p></div>;
const Tournaments = () => <div className="p-4"><h2>Tournaments</h2><p>Coming soon...</p></div>;
const Events = () => <div className="p-4"><h2>Events</h2><p>Coming soon...</p></div>;

function App() {
  return (
    <Router>
      <Routes>
        <Route path="/login" element={<Login />} />
        <Route path="/" element={<Layout />}>
          <Route index element={<Navigate to="/dashboard" replace />} />
          <Route path="dashboard" element={<Dashboard />} />
          <Route path="persons" element={<PersonManagement />} />
          <Route path="sports" element={<SportsManagement />} />
          <Route path="courts" element={<CourtManagement />} />
          <Route path="clubs" element={<ClubManagement />} />
          <Route path="reservations" element={<Reservations />} />
          <Route path="courses" element={<Courses />} />
          <Route path="tournaments" element={<Tournaments />} />
          <Route path="events" element={<Events />} />
        </Route>
      </Routes>
    </Router>
  );
}

export default App;
