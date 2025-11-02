import React, { useState } from 'react';
import { useNavigate } from 'react-router-dom';
import { Card } from 'primereact/card';
import { InputText } from 'primereact/inputtext';
import { Password } from 'primereact/password';
import { Button } from 'primereact/button';
import { Dropdown } from 'primereact/dropdown';
import './Login.css';

const Login = () => {
  const navigate = useNavigate();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [role, setRole] = useState(null);
  const [loading, setLoading] = useState(false);

  const roles = [
    { label: 'Customer', value: 'CUSTOMER' },
    { label: 'Club Admin', value: 'CLUB_ADMIN' },
    { label: 'Club Employee', value: 'CLUB_EMPLOYEE' }
  ];

  const handleLogin = async (e) => {
    e.preventDefault();
    setLoading(true);
    
    // Simulate API call
    setTimeout(() => {
      setLoading(false);
      navigate('/dashboard');
    }, 1000);
  };

  return (
    <div className="login-container">
      <div className="login-content">
        <Card className="login-card">
          <div className="text-center mb-5">
            <i className="pi pi-trophy" style={{ fontSize: '3rem', color: '#42A5F5' }}></i>
            <h2 className="mt-3">Sports Club Management</h2>
            <p className="text-600">Sign in to continue</p>
          </div>

          <form onSubmit={handleLogin}>
            <div className="field mb-4">
              <label htmlFor="email" className="block mb-2">Email</label>
              <InputText
                id="email"
                type="email"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                placeholder="Enter your email"
                className="w-full"
                required
              />
            </div>

            <div className="field mb-4">
              <label htmlFor="password" className="block mb-2">Password</label>
              <Password
                id="password"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                placeholder="Enter your password"
                className="w-full"
                inputClassName="w-full"
                toggleMask
                feedback={false}
                required
              />
            </div>

            <div className="field mb-4">
              <label htmlFor="role" className="block mb-2">Select Role</label>
              <Dropdown
                id="role"
                value={role}
                options={roles}
                onChange={(e) => setRole(e.value)}
                placeholder="Select your role"
                className="w-full"
                required
              />
            </div>

            <Button
              type="submit"
              label="Sign In"
              icon="pi pi-sign-in"
              className="w-full"
              loading={loading}
            />
          </form>

          <div className="text-center mt-4">
            <a href="#forgot" className="text-600">Forgot password?</a>
          </div>
        </Card>
      </div>
    </div>
  );
};

export default Login;
