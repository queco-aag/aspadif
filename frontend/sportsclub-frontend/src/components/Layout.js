import React, { useState } from 'react';
import { Outlet, useNavigate } from 'react-router-dom';
import { Menubar } from 'primereact/menubar';
import { Avatar } from 'primereact/avatar';
import { Badge } from 'primereact/badge';

const Layout = () => {
  const navigate = useNavigate();
  const [user] = useState({ name: 'Admin User', role: 'CLUB_ADMIN' });

  const items = [
    {
      label: 'Dashboard',
      icon: 'pi pi-home',
      command: () => navigate('/dashboard')
    },
    {
      label: 'Management',
      icon: 'pi pi-users',
      items: [
        {
          label: 'Persons',
          icon: 'pi pi-user',
          command: () => navigate('/persons')
        },
        {
          label: 'Sports',
          icon: 'pi pi-flag',
          command: () => navigate('/sports')
        },
        {
          label: 'Courts',
          icon: 'pi pi-map',
          command: () => navigate('/courts')
        },
        {
          label: 'Clubs',
          icon: 'pi pi-building',
          command: () => navigate('/clubs')
        }
      ]
    },
    {
      label: 'Operations',
      icon: 'pi pi-calendar',
      items: [
        {
          label: 'Reservations',
          icon: 'pi pi-calendar-plus',
          command: () => navigate('/reservations')
        },
        {
          label: 'Courses',
          icon: 'pi pi-book',
          command: () => navigate('/courses')
        },
        {
          label: 'Tournaments',
          icon: 'pi pi-trophy',
          command: () => navigate('/tournaments')
        },
        {
          label: 'Events',
          icon: 'pi pi-star',
          command: () => navigate('/events')
        }
      ]
    }
  ];

  const end = (
    <div className="flex align-items-center gap-2">
      <Badge value="3" severity="warning"></Badge>
      <Avatar label={user.name.charAt(0)} size="large" shape="circle" />
    </div>
  );

  return (
    <div className="app-container">
      <Menubar model={items} end={end} />
      <main className="main-content">
        <Outlet />
      </main>
    </div>
  );
};

export default Layout;
