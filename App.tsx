import React from 'react';
import { HashRouter as Router, Routes, Route } from 'react-router-dom';
import { Header } from './components/Header';
import { Hero } from './components/Hero';
import { Services } from './components/Services';
import { GmbExplanation } from './components/GmbExplanation';
import { WebDesignExplanation } from './components/WebDesignExplanation';
import { About } from './components/About';
import { Footer } from './components/Footer';

// Component for the Landing Page layout
const Home: React.FC = () => {
  return (
    <>
      <Header />
      <Hero />
      <Services />
      <About />
    </>
  );
};

// Component for the standalone GMB Page (Scroll to top on mount)
const GmbPage: React.FC = () => {
  React.useEffect(() => {
    window.scrollTo(0, 0);
  }, []);

  return <GmbExplanation />;
};

// Component for the standalone Web Design Page (Scroll to top on mount)
const WebDesignPage: React.FC = () => {
  React.useEffect(() => {
    window.scrollTo(0, 0);
  }, []);

  return <WebDesignExplanation />;
};

const App: React.FC = () => {
  return (
    <Router>
      <div className="min-h-screen bg-white text-gray-800 flex flex-col">
        <main className="flex-grow">
          <Routes>
            <Route path="/" element={<Home />} />
            <Route path="/otimizacao-perfil-google" element={<GmbPage />} />
            <Route path="/web-design" element={<WebDesignPage />} />
          </Routes>
        </main>
        <Footer />
      </div>
    </Router>
  );
};

export default App;
