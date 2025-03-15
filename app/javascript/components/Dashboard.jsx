import React from 'react';
import { Link } from 'react-router-dom';

const StatCard = ({ title, count, icon: Icon }) => (
  <div className="bg-white overflow-hidden shadow rounded-lg">
    <div className="p-5">
      <div className="flex items-center">
        <div className="flex-shrink-0">
          <Icon className="h-6 w-6 text-gray-400" aria-hidden="true" />
        </div>
        <div className="ml-5 w-0 flex-1">
          <dl>
            <dt className="text-sm font-medium text-gray-500 truncate">{title}</dt>
            <dd className="text-lg font-medium text-gray-900">{count}</dd>
          </dl>
        </div>
      </div>
    </div>
    <div className="bg-gray-50 px-5 py-3">
      <div className="text-sm">
        <Link
          to={`/${title.toLowerCase()}`}
          className="font-medium text-indigo-700 hover:text-indigo-900"
        >
          Ver todos
        </Link>
      </div>
    </div>
  </div>
);

const Dashboard = () => {
  const stats = [
    { title: 'Armas', count: 12 },
    { title: 'Guardas', count: 24 },
    { title: 'Movimentações', count: 36 },
  ];

  return (
    <div className="mt-8">
      <div className="max-w-6xl mx-auto px-4 sm:px-6 lg:px-8">
        <h2 className="text-lg leading-6 font-medium text-gray-900">Dashboard</h2>
        <div className="mt-2 grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
          {stats.map((item) => (
            <StatCard key={item.title} {...item} />
          ))}
        </div>
      </div>
    </div>
  );
};

export default Dashboard; 