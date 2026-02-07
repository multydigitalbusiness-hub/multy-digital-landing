import React, { useState, useEffect } from 'react';
import { Menu, X, MessageCircle } from 'lucide-react';
import { Logo } from './Logo';
import { Button } from './Button';
import { NavLink } from '../types';
import { useLocation, useNavigate, Link } from 'react-router-dom';

const navLinks: NavLink[] = [
  { label: 'Home', href: '#home' },
  { label: 'Serviços', href: '#servicos' },
  { label: 'Sobre nós', href: '#sobre' },
  { label: 'Contato', href: '#contato' },
];

export const Header: React.FC = () => {
  const [isScrolled, setIsScrolled] = useState(false);
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false);
  const location = useLocation();
  const navigate = useNavigate();

  useEffect(() => {
    const handleScroll = () => {
      setIsScrolled(window.scrollY > 20);
    };
    window.addEventListener('scroll', handleScroll);
    return () => window.removeEventListener('scroll', handleScroll);
  }, []);

  const toggleMenu = () => setIsMobileMenuOpen(!isMobileMenuOpen);

  const openWhatsApp = () => {
    window.open('https://wa.me/5561982768672', '_blank');
  };

  const handleNavigation = (href: string) => {
    setIsMobileMenuOpen(false);
    
    // Extract target id (e.g., "#servicos" -> "servicos")
    const targetId = href.replace('#', '');
    
    if (location.pathname === '/') {
      // If on home, just scroll
      const element = document.getElementById(targetId);
      if (element) {
        element.scrollIntoView({ behavior: 'smooth' });
      } else if (href === '#home') {
        window.scrollTo({ top: 0, behavior: 'smooth' });
      }
    } else {
      // If on another page, navigate to home then scroll
      navigate('/');
      // Timeout to allow navigation to render Home before scrolling
      setTimeout(() => {
        const element = document.getElementById(targetId);
        if (element) {
          element.scrollIntoView({ behavior: 'smooth' });
        } else if (href === '#home') {
          window.scrollTo({ top: 0, behavior: 'smooth' });
        }
      }, 100);
    }
  };

  return (
    <header 
      className={`fixed top-0 left-0 w-full z-50 transition-all duration-300 ${
        isScrolled ? 'bg-white shadow-md py-2' : 'bg-white/95 backdrop-blur-sm py-4'
      }`}
    >
      <div className="container mx-auto px-4 md:px-6">
        <div className="flex items-center justify-between">
          
          {/* Logo */}
          <Link to="/" className="flex-shrink-0 group hover:opacity-90 transition-opacity" onClick={() => window.scrollTo(0,0)}>
            <Logo />
          </Link>

          {/* Desktop Navigation */}
          <nav className="hidden md:flex items-center space-x-8">
            {navLinks.map((link) => (
              <button 
                key={link.label} 
                onClick={() => handleNavigation(link.href)}
                className="text-brand-navy font-semibold hover:text-brand-orange transition-colors cursor-pointer"
              >
                {link.label}
              </button>
            ))}
          </nav>

          {/* CTA Button Desktop - GREEN */}
          <div className="hidden md:block">
            <Button variant="green" onClick={openWhatsApp}>
              <MessageCircle size={20} />
              WhatsApp
            </Button>
          </div>

          {/* Mobile Menu Button */}
          <button 
            className="md:hidden text-brand-navy p-2"
            onClick={toggleMenu}
            aria-label="Toggle menu"
          >
            {isMobileMenuOpen ? <X size={28} /> : <Menu size={28} />}
          </button>
        </div>
      </div>

      {/* Mobile Navigation Dropdown */}
      <div 
        className={`md:hidden absolute top-full left-0 w-full bg-white border-t transition-all duration-300 origin-top ${
          isMobileMenuOpen ? 'opacity-100 scale-y-100 visible' : 'opacity-0 scale-y-0 invisible'
        }`}
      >
        <div className="flex flex-col p-6 space-y-4 shadow-xl">
          {navLinks.map((link) => (
            <button 
              key={link.label} 
              onClick={() => handleNavigation(link.href)}
              className="text-xl font-semibold text-brand-navy py-2 border-b border-gray-100 text-left"
            >
              {link.label}
            </button>
          ))}
          <Button variant="green" className="w-full mt-4" onClick={openWhatsApp}>
            <MessageCircle size={20} />
            Fale no WhatsApp
          </Button>
        </div>
      </div>
    </header>
  );
};
