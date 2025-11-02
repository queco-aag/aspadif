import React from 'react';
import { Card } from 'primereact/card';
import { Chart } from 'primereact/chart';

const Dashboard = () => {
  const chartData = {
    labels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
    datasets: [
      {
        label: 'Reservations',
        data: [12, 19, 15, 25, 22, 30, 28],
        fill: false,
        borderColor: '#42A5F5',
        tension: 0.4
      }
    ]
  };

  const chartOptions = {
    maintainAspectRatio: false,
    aspectRatio: 0.6,
    plugins: {
      legend: {
        display: true
      }
    }
  };

  return (
    <div>
      <h1 className="mb-4">Dashboard</h1>
      
      <div className="grid">
        <div className="col-12 md:col-6 lg:col-3">
          <Card className="dashboard-card">
            <div className="stat-card">
              <i className="pi pi-users" style={{ fontSize: '2rem', color: '#42A5F5' }}></i>
              <div className="stat-value">245</div>
              <div className="stat-label">Total Members</div>
            </div>
          </Card>
        </div>
        
        <div className="col-12 md:col-6 lg:col-3">
          <Card className="dashboard-card">
            <div className="stat-card">
              <i className="pi pi-calendar" style={{ fontSize: '2rem', color: '#66BB6A' }}></i>
              <div className="stat-value">128</div>
              <div className="stat-label">Active Reservations</div>
            </div>
          </Card>
        </div>
        
        <div className="col-12 md:col-6 lg:col-3">
          <Card className="dashboard-card">
            <div className="stat-card">
              <i className="pi pi-book" style={{ fontSize: '2rem', color: '#FFA726' }}></i>
              <div className="stat-value">12</div>
              <div className="stat-label">Active Courses</div>
            </div>
          </Card>
        </div>
        
        <div className="col-12 md:col-6 lg:col-3">
          <Card className="dashboard-card">
            <div className="stat-card">
              <i className="pi pi-trophy" style={{ fontSize: '2rem', color: '#EF5350' }}></i>
              <div className="stat-value">3</div>
              <div className="stat-label">Upcoming Tournaments</div>
            </div>
          </Card>
        </div>
      </div>

      <div className="grid mt-4">
        <div className="col-12 lg:col-8">
          <Card title="Weekly Reservations">
            <Chart type="line" data={chartData} options={chartOptions} />
          </Card>
        </div>
        
        <div className="col-12 lg:col-4">
          <Card title="Recent Activity">
            <ul className="list-none p-0 m-0">
              <li className="flex align-items-center py-3 px-2 border-bottom-1 surface-border">
                <i className="pi pi-user mr-3 text-primary"></i>
                <span className="text-900">New member registered</span>
              </li>
              <li className="flex align-items-center py-3 px-2 border-bottom-1 surface-border">
                <i className="pi pi-calendar mr-3 text-green-500"></i>
                <span className="text-900">Court reservation made</span>
              </li>
              <li className="flex align-items-center py-3 px-2 border-bottom-1 surface-border">
                <i className="pi pi-trophy mr-3 text-orange-500"></i>
                <span className="text-900">Tournament created</span>
              </li>
              <li className="flex align-items-center py-3 px-2">
                <i className="pi pi-star mr-3 text-purple-500"></i>
                <span className="text-900">Event scheduled</span>
              </li>
            </ul>
          </Card>
        </div>
      </div>
    </div>
  );
};

export default Dashboard;
