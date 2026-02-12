import React, { useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { 
  Home, 
  FileText, 
  MessageCircle, 
  LogOut, 
  Sun, 
  Moon, 
  Bell,
  Shield,
  Car,
  Home as HomeIcon,
  Heart,
  ChevronRight,
  Plus
} from 'lucide-react';

// --- Sub-components ---

const Badge = ({ children, status }) => {
  const colors = {
    active: 'bg-green-100 text-green-700 dark:bg-green-900/30 dark:text-green-400',
    review: 'bg-yellow-100 text-yellow-700 dark:bg-yellow-900/30 dark:text-yellow-400',
  };
  return (
    <span className={`px-3 py-1 rounded-full text-[10px] font-bold uppercase tracking-wider ${colors[status]}`}>
      {children}
    </span>
  );
};

const PolicyCard = ({ icon: Icon, title, id, status, type }) => {
  const typeStyles = {
    auto: 'bg-blue-100 text-blue-600 dark:bg-blue-900/30',
    home: 'bg-amber-100 text-amber-600 dark:bg-amber-900/30',
    life: 'bg-red-100 text-red-600 dark:bg-red-900/30',
  };
  
  return (
    <motion.div 
      whileTap={{ scale: 0.98 }}
      className="flex items-center gap-4 p-4 bg-white dark:bg-slate-800 border border-slate-100 dark:border-slate-700 rounded-2xl shadow-sm mb-3"
    >
      <div className={`w-12 h-12 rounded-xl flex items-center justify-center ${typeStyles[type]}`}>
        <Icon size={24} />
      </div>
      <div className="flex-1">
        <h4 className="font-bold text-slate-800 dark:text-white">{title}</h4>
        <p className="text-xs text-slate-500 dark:text-slate-400">{id}</p>
      </div>
      <Badge status={status}>{status}</Badge>
    </motion.div>
  );
};

// --- Views ---

const LoginView = ({ onLogin }) => {
  return (
    <div className="min-h-screen flex flex-col p-8 bg-white dark:bg-slate-900">
      <div className="flex-1 flex flex-col justify-center">
        <div className="text-center mb-10">
          <div className="w-20 h-20 bg-blue-600 rounded-3xl flex items-center justify-center mx-auto mb-4 shadow-xl shadow-blue-500/30 text-white">
            <Shield size={40} />
          </div>
          <h1 className="text-3xl font-extrabold text-slate-900 dark:text-white">Insurify</h1>
          <p className="text-slate-500 dark:text-slate-400">Secure Your Future, Simpler.</p>
        </div>
        
        <form className="space-y-4" onSubmit={(e) => { e.preventDefault(); onLogin(); }}>
          <div>
            <label className="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Email Address</label>
            <input type="email" className="w-full p-4 bg-slate-50 dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-xl outline-none focus:ring-2 focus:ring-blue-500 transition-all dark:text-white" placeholder="alex@example.com" required />
          </div>
          <div>
            <label className="block text-sm font-bold text-slate-700 dark:text-slate-300 mb-2">Password</label>
            <input type="password" className="w-full p-4 bg-slate-50 dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded-xl outline-none focus:ring-2 focus:ring-blue-500 transition-all dark:text-white" placeholder="••••••••" required />
          </div>
          <button type="submit" className="w-full py-4 bg-blue-600 text-white font-bold rounded-xl shadow-lg shadow-blue-500/40 hover:bg-blue-700 transition-all active:scale-[0.98]">
            Login
          </button>
        </form>
      </div>
      
      <div className="text-center pb-4 text-slate-500 dark:text-slate-400 text-sm">
        New to Insurify? <span className="text-blue-600 font-bold">Sign Up</span>
      </div>
    </div>
  );
};

const DashboardView = ({ isDark, toggleTheme }) => {
  return (
    <div className="pb-24">
      <header className="flex justify-between items-center p-6">
        <div>
          <p className="text-sm font-medium text-slate-500 dark:text-slate-400">Good Morning,</p>
          <h1 className="text-2xl font-black text-slate-900 dark:text-white tracking-tight">Alex Johnson</h1>
        </div>
        <div className="flex gap-3">
          <button onClick={toggleTheme} className="p-3 rounded-full bg-white dark:bg-slate-800 border border-slate-100 dark:border-slate-700 text-slate-700 dark:text-slate-200 shadow-sm">
            {isDark ? <Sun size={20} /> : <Moon size={20} />}
          </button>
          <div className="w-11 h-11 rounded-full bg-gradient-to-tr from-blue-600 to-indigo-600 flex items-center justify-center text-white font-bold text-sm shadow-md">
            AJ
          </div>
        </div>
      </header>

      <section className="px-6 grid grid-cols-2 gap-4 mb-8">
        <div className="bg-blue-600 p-5 rounded-[2rem] text-white shadow-xl shadow-blue-500/30">
          <span className="text-[11px] font-bold opacity-80 block mb-1">Active Policies</span>
          <h2 className="text-4xl font-black">04</h2>
        </div>
        <div className="bg-amber-500 p-5 rounded-[2rem] text-white shadow-xl shadow-amber-500/30">
          <span className="text-[11px] font-bold opacity-80 block mb-1">Upcoming Premium</span>
          <h2 className="text-2xl font-black">$142.50</h2>
          <span className="text-[9px] font-black uppercase mt-1 block">Due Oct 24</span>
        </div>
      </section>

      <section className="px-6 mb-8">
        <h3 className="text-lg font-bold text-slate-900 dark:text-white mb-4">Quick Actions</h3>
        <div className="grid grid-cols-4 gap-2">
          {[
            { label: 'Claim', icon: '📄', color: 'bg-red-50' },
            { label: 'New', icon: '➕', color: 'bg-blue-50' },
            { label: 'Support', icon: '💬', color: 'bg-indigo-50' },
            { label: 'Pay', icon: '💳', color: 'bg-green-50' }
          ].map((action, i) => (
            <motion.button 
              key={i}
              whileTap={{ scale: 0.9 }}
              className="flex flex-col items-center gap-2"
            >
              <div className="w-16 h-16 bg-white dark:bg-slate-800 border border-slate-100 dark:border-slate-700 rounded-2xl flex items-center justify-center text-2xl shadow-sm">
                {action.icon}
              </div>
              <span className="text-[10px] font-bold text-slate-500 dark:text-slate-400">{action.label}</span>
            </motion.button>
          ))}
        </div>
      </section>

      <section className="px-6">
        <div className="flex justify-between items-center mb-4">
          <h3 className="text-lg font-bold text-slate-900 dark:text-white">Recent Policies</h3>
          <span className="text-sm font-bold text-blue-600">See All</span>
        </div>
        <div className="flex flex-col">
          <PolicyCard icon={Car} title="Auto Insurance" id="TESLA Model 3 • #29481" status="active" type="auto" />
          <PolicyCard icon={HomeIcon} title="Home Secure" id="Primary Residence • #11029" status="active" type="home" />
          <PolicyCard icon={Heart} title="Family Life" id="Term Life • #88214" status="review" type="life" />
        </div>
      </section>

      <div className="mx-6 mt-6 p-6 bg-slate-900 rounded-[2rem] flex justify-between items-center text-white overflow-hidden relative">
        <div className="relative z-10">
          <h3 className="text-lg font-bold mb-1">Travel Stress-Free</h3>
          <p className="text-xs opacity-70 mb-4 max-w-[150px]">Get covered for your next trip from $5/day.</p>
          <button className="px-5 py-2 bg-white text-slate-900 rounded-full text-xs font-bold">Explore</button>
        </div>
        <div className="text-6xl grayscale opacity-30 mt-4">🌍</div>
      </div>
    </div>
  );
};

// --- Main App ---

export default function App() {
  const [isLoggedIn, setIsLoggedIn] = useState(false);
  const [isDark, setIsDark] = useState(false);
  const [activeTab, setActiveTab] = useState('home');

  const toggleTheme = () => {
    setIsDark(!isDark);
    document.documentElement.classList.toggle('dark');
  };

  return (
    <div className={`min-h-screen ${isDark ? 'dark bg-slate-900' : 'bg-slate-50'}`}>
      <AnimatePresence mode="wait">
        {!isLoggedIn ? (
          <motion.div
            key="login"
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            exit={{ opacity: 0 }}
          >
            <LoginView onLogin={() => setIsLoggedIn(true)} />
          </motion.div>
        ) : (
          <motion.div
            key="app"
            initial={{ opacity: 0, y: 20 }}
            animate={{ opacity: 1, y: 0 }}
            className="max-w-md mx-auto relative"
          >
            <DashboardView isDark={isDark} toggleTheme={toggleTheme} />
            
            <nav className="fixed bottom-6 left-6 right-6 max-w-md mx-auto glass rounded-[2.5rem] h-20 flex items-center justify-around px-2 shadow-2xl z-50">
              {[
                { id: 'home', icon: Home, label: 'Home' },
                { id: 'policies', icon: FileText, label: 'Policies' },
                { id: 'support', icon: MessageCircle, label: 'Support' },
                { id: 'logout', icon: LogOut, label: 'Exit' }
              ].map((item) => (
                <button
                  key={item.id}
                  onClick={() => {
                    if (item.id === 'logout') setIsLoggedIn(false);
                    else setActiveTab(item.id);
                  }}
                  className={`flex flex-col items-center gap-1 px-4 py-2 rounded-2xl transition-all ${
                    activeTab === item.id ? 'text-blue-600' : 'text-slate-400'
                  }`}
                >
                  <item.icon size={22} fill={activeTab === item.id ? "currentColor" : "none"} strokeWidth={activeTab === item.id ? 2.5 : 2} />
                  <span className="text-[10px] font-bold">{item.label}</span>
                </button>
              ))}
            </nav>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
}
