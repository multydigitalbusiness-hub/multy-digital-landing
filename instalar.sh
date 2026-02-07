#!/bin/bash

echo "Criando estrutura de pastas..."
mkdir -p components

echo "Criando index.tsx..."
cat << 'EOF' > index.tsx
import React from 'react';
import ReactDOM from 'react-dom/client';
import App from './App';

const rootElement = document.getElementById('root');
if (!rootElement) {
  throw new Error("Could not find root element to mount to");
}

const root = ReactDOM.createRoot(rootElement);
root.render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
EOF

echo "Criando metadata.json..."
cat << 'EOF' > metadata.json
{
  "name": "Multy Digital Landing Page",
  "description": "Institutional landing page for a digital marketing agency focused on local businesses.",
  "requestFramePermissions": []
}
EOF

echo "Criando index.html..."
cat << 'EOF' > index.html
<!DOCTYPE html>
<html lang="pt-BR" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Multy Digital - Marketing Local</title>
    <meta name="description" content="Marketing digital focado em resultados reais para empresas locais.">
    
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700;800;900&display=swap" rel="stylesheet">
    
    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
      tailwind.config = {
        theme: {
          extend: {
            colors: {
              brand: {
                navy: '#003366',
                orange: '#FF8C00',
                green: '#34A853',
                blue: '#4285F4',
                red: '#EA4335',
                yellow: '#FBBC05'
              }
            },
            fontFamily: {
              sans: ['Inter', 'sans-serif'],
            },
          },
        },
      }
    </script>
    <script type="importmap">
{
  "imports": {
    "react": "https://esm.sh/react@^19.2.4",
    "react-dom/client": "https://esm.sh/react-dom@^19.2.4/client",
    "react/": "https://esm.sh/react@^19.2.4/",
    "lucide-react": "https://esm.sh/lucide-react@^0.563.0",
    "react-dom/": "https://esm.sh/react-dom@^19.2.4/",
    "react-router-dom": "https://esm.sh/react-router-dom@6.22.3"
  }
}
</script>
</head>
<body class="font-sans text-gray-800 antialiased bg-white">
    <div id="root"></div>
    <script type="module" src="./index.tsx"></script>
</body>
</html>
EOF

echo "Criando types.ts..."
cat << 'EOF' > types.ts
import React from 'react';

export interface ServiceItem {
  id: string;
  title: string;
  subtitle: string;
  icon: React.ReactNode;
  whatsappMessage?: string;
}

export interface NavLink {
  label: string;
  href: string;
}
EOF

echo "Criando components/Logo.tsx..."
cat << 'EOF' > components/Logo.tsx
import React from 'react';

export const Logo: React.FC = () => {
  return (
    <div className="flex flex-col items-center justify-center select-none pt-1">
      {/* Diamonds Row - Removed negative margin for overlap, added gap for separation */}
      <div className="flex items-center justify-center mb-1 gap-1">
        {/* Blue Diamond */}
        <div className="w-[18px] h-[18px] bg-[#4285F4] rotate-45 rounded-[2px] z-10 opacity-90"></div>
        {/* Red Diamond */}
        <div className="w-[18px] h-[18px] bg-[#EA4335] rotate-45 rounded-[2px] z-20 opacity-90"></div>
        {/* Yellow Diamond */}
        <div className="w-[18px] h-[18px] bg-[#FBBC05] rotate-45 rounded-[2px] z-30 opacity-90"></div>
        {/* Green Diamond */}
        <div className="w-[18px] h-[18px] bg-[#34A853] rotate-45 rounded-[2px] z-40 opacity-90"></div>
      </div>
      
      {/* Text Section */}
      <div className="relative flex flex-col items-center -mt-1">
        {/* Multy Text */}
        <h1 className="text-[2.6rem] font-black italic text-[#003366] tracking-tighter leading-none relative z-10" 
            style={{ fontFamily: 'Inter, sans-serif', transform: 'scaleX(1.02)' }}>
          Multy
        </h1>
        
        {/* Swoosh SVG Removed */}
        
        {/* Digital Text */}
        <span className="block text-[0.7rem] font-bold text-[#EA4335] tracking-[0.4em] uppercase mt-1 relative z-10 pl-1">
          DIGITAL
        </span>
      </div>
    </div>
  );
};
EOF

echo "Criando components/Button.tsx..."
cat << 'EOF' > components/Button.tsx
import React from 'react';

interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: 'primary' | 'outline' | 'white' | 'green';
  children: React.ReactNode;
  className?: string;
}

export const Button: React.FC<ButtonProps> = ({ 
  variant = 'primary', 
  children, 
  className = '', 
  ...props 
}) => {
  const baseStyles = "px-6 py-3 rounded-full font-bold transition-all duration-300 transform hover:-translate-y-0.5 shadow-md flex items-center justify-center gap-2";
  
  const variants = {
    primary: "bg-brand-orange text-white hover:bg-orange-600 hover:shadow-lg",
    outline: "border-2 border-brand-orange text-brand-orange hover:bg-brand-orange hover:text-white",
    white: "bg-white text-brand-navy hover:bg-gray-100",
    green: "bg-brand-green text-white hover:bg-green-600 hover:shadow-lg",
  };

  return (
    <button 
      className={`${baseStyles} ${variants[variant]} ${className}`} 
      {...props}
    >
      {children}
    </button>
  );
};
EOF

echo "Criando components/Header.tsx..."
cat << 'EOF' > components/Header.tsx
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
EOF

echo "Criando components/Hero.tsx..."
cat << 'EOF' > components/Hero.tsx
import React from 'react';
import { Button } from './Button';
import { ArrowRight } from 'lucide-react';

export const Hero: React.FC = () => {
  const openWhatsApp = () => {
    // WhatsApp with specific number and message
    window.open('https://wa.me/5561982768672?text=Ol%C3%A1%2C%20quero%20vender%20mais!', '_blank');
  };

  const scrollToServices = () => {
    document.getElementById('servicos')?.scrollIntoView({ behavior: 'smooth'});
  };

  return (
    <section id="home" className="relative pt-32 pb-20 lg:pt-48 lg:pb-32 overflow-hidden">
      
      {/* Background Image with Overlay */}
      <div className="absolute inset-0 z-0">
        <img 
          src="https://images.unsplash.com/photo-1556740738-b6a63e27c4df?ixlib=rb-1.2.1&auto=format&fit=crop&w=1950&q=80" 
          alt="Casal feliz contando dinheiro no balcão" 
          className="w-full h-full object-cover"
        />
        <div className="absolute inset-0 bg-brand-navy/80 mix-blend-multiply"></div>
        <div className="absolute inset-0 bg-gradient-to-t from-brand-navy/90 via-transparent to-transparent"></div>
      </div>

      <div className="container mx-auto px-4 relative z-10 text-center md:text-left">
        <div className="max-w-3xl">
          <h1 className="text-4xl md:text-5xl lg:text-6xl font-extrabold text-white leading-tight mb-6 drop-shadow-lg">
            Marketing digital focado em <span className="text-brand-orange">resultados reais</span> para empresas locais
          </h1>
          <p className="text-xl md:text-2xl text-gray-200 mb-10 font-light max-w-2xl leading-relaxed">
            Transforme buscas no Google em clientes reais todos os dias.
          </p>
          
          <div className="flex flex-col sm:flex-row gap-4 justify-center md:justify-start">
            {/* Kept Orange (default primary) as requested */}
            <Button className="text-lg px-8 py-4" onClick={openWhatsApp}>
              Quero Vender Mais
              <ArrowRight className="ml-2" />
            </Button>
            <Button variant="white" className="text-lg px-8 py-4" onClick={scrollToServices}>
              Nossos Serviços
            </Button>
          </div>
        </div>
      </div>
    </section>
  );
};
EOF

echo "Criando components/Services.tsx..."
cat << 'EOF' > components/Services.tsx
import React from 'react';
import { MapPin, Globe, MessageSquareText, ArrowRight } from 'lucide-react';
import { ServiceItem } from '../types';
import { Link } from 'react-router-dom';

const services: ServiceItem[] = [
  {
    id: 'gmb',
    title: 'Perfil de Empresa no Google',
    subtitle: 'Otimização completa do seu perfil para aparecer no mapa e nos resultados de busca local',
    icon: <MapPin className="w-12 h-12 text-brand-orange" />,
    whatsappMessage: 'Olá! Gostaria de saber mais sobre o Perfil de Empresa no Google.'
  },
  {
    id: 'web',
    title: 'Web Design',
    subtitle: 'Criação de sites e Landing Pages focados em conversão e performance.',
    icon: <Globe className="w-12 h-12 text-brand-orange" />,
    whatsappMessage: 'Olá! Gostaria de saber mais sobre Web Design e Landing Pages.'
  },
  {
    id: 'auto',
    title: 'Automação e Atendimento',
    subtitle: 'Configuração do WhatsApp com catálogo, mensagem e integração. Atenda melhor e venda mais',
    icon: <MessageSquareText className="w-12 h-12 text-brand-orange" />,
    whatsappMessage: 'Olá! Gostaria de saber mais sobre Automação e Atendimento.'
  },
];

export const Services: React.FC = () => {
  return (
    <section id="servicos" className="py-24 bg-gray-50">
      <div className="container mx-auto px-4">
        <div className="text-center mb-16">
          <h2 className="text-brand-orange font-bold tracking-wider uppercase text-sm mb-2">O que fazemos</h2>
          <h3 className="text-3xl md:text-4xl font-bold text-brand-navy">Soluções Completas para seu Negócio</h3>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
          {services.map((service) => (
            <div 
              key={service.id} 
              className="bg-white rounded-xl p-8 shadow-lg hover:shadow-xl transition-shadow duration-300 border-b-4 border-transparent hover:border-brand-orange group flex flex-col items-start"
            >
              <div className="mb-6 p-4 bg-orange-50 rounded-full w-fit group-hover:scale-110 transition-transform duration-300">
                {service.icon}
              </div>
              <h4 className="text-2xl font-bold text-brand-navy mb-4">{service.title}</h4>
              <p className="text-gray-600 leading-relaxed mb-6 flex-grow">
                {service.subtitle}
              </p>
              
              {service.id === 'gmb' || service.id === 'web' ? (
                /* Link Interno para páginas de detalhes */
                <Link 
                  to={service.id === 'gmb' ? "/otimizacao-perfil-google" : "/web-design"}
                  className="inline-flex items-center text-brand-orange font-bold hover:text-orange-600 transition-colors group-hover:translate-x-2 duration-300"
                >
                  Saiba mais <ArrowRight className="ml-2 w-4 h-4" />
                </Link>
              ) : (
                /* Link Externo para WhatsApp */
                <a 
                  href={`https://wa.me/5561982768672?text=${encodeURIComponent(service.whatsappMessage || '')}`}
                  target="_blank" 
                  rel="noopener noreferrer"
                  className="inline-flex items-center text-brand-orange font-bold hover:text-orange-600 transition-colors group-hover:translate-x-2 duration-300"
                >
                  Saiba mais <ArrowRight className="ml-2 w-4 h-4" />
                </a>
              )}
            </div>
          ))}
        </div>
      </div>
    </section>
  );
};
EOF

echo "Criando components/About.tsx..."
cat << 'EOF' > components/About.tsx
import React from 'react';
import { CheckCircle } from 'lucide-react';

export const About: React.FC = () => {
  return (
    <section id="sobre" className="py-20 bg-white">
      <div className="container mx-auto px-4">
        <div className="flex flex-col lg:flex-row items-center gap-12">
          <div className="lg:w-1/2">
            <img 
              src="https://images.unsplash.com/photo-1522071820081-009f0129c71c?ixlib=rb-1.2.1&auto=format&fit=crop&w=1950&q=80" 
              alt="Equipe trabalhando" 
              className="rounded-lg shadow-2xl"
            />
          </div>
          <div className="lg:w-1/2">
            <h2 className="text-3xl md:text-4xl font-bold text-brand-navy mb-6">
              Por que escolher a Multy Digital?
            </h2>
            <p className="text-lg text-gray-600 mb-8 leading-relaxed">
              Não somos apenas uma agência de postagens. Somos parceiros de crescimento focados em trazer retorno sobre o seu investimento. Entendemos as dores do empresário local e sabemos exatamente como posicionar sua marca para vender mais.
            </p>
            <ul className="space-y-4">
              {[
                "Estratégias personalizadas para o seu nicho",
                "Foco total em vendas e leads qualificados",
                "Transparência e relatórios mensais",
                "Suporte próximo e dedicado"
              ].map((item, index) => (
                <li key={index} className="flex items-center text-gray-700 font-medium">
                  <CheckCircle className="text-brand-orange w-6 h-6 mr-3 flex-shrink-0" />
                  {item}
                </li>
              ))}
            </ul>
          </div>
        </div>
      </div>
    </section>
  );
};
EOF

echo "Criando components/Footer.tsx..."
cat << 'EOF' > components/Footer.tsx
import React from 'react';
import { Instagram, Facebook, Linkedin } from 'lucide-react';

export const Footer: React.FC = () => {
  return (
    <footer id="contato" className="bg-brand-navy text-white pt-8 pb-4">
      <div className="container mx-auto px-4">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-6 mb-6">
          {/* Brand */}
          <div className="col-span-1 md:col-span-1">
            <h3 className="font-bold text-lg mb-2 text-white">Multy Digital</h3>
            <p className="text-gray-300 text-sm leading-relaxed">
              Transformando empresas locais em referências de mercado através do poder do digital.
            </p>
          </div>

          {/* Links */}
          <div>
            <h4 className="font-bold text-base mb-2 text-brand-orange">Links Rápidos</h4>
            <ul className="space-y-1 text-sm">
              <li><a href="#home" className="text-gray-300 hover:text-white transition-colors">Home</a></li>
              <li><a href="#servicos" className="text-gray-300 hover:text-white transition-colors">Serviços</a></li>
              <li><a href="#sobre" className="text-gray-300 hover:text-white transition-colors">Sobre Nós</a></li>
              <li><a href="#contato" className="text-gray-300 hover:text-white transition-colors">Contato</a></li>
            </ul>
          </div>

          {/* Contact */}
          <div>
            <h4 className="font-bold text-base mb-2 text-brand-orange">Contato</h4>
            <ul className="space-y-1 text-sm text-gray-300">
              <li>contato@multydigital.com.br</li>
              <li>(11) 99999-9999</li>
              <li>São Paulo, SP</li>
            </ul>
          </div>

          {/* Social */}
          <div>
            <h4 className="font-bold text-base mb-2 text-brand-orange">Siga-nos</h4>
            <div className="flex space-x-3">
              <a href="#" className="w-8 h-8 rounded-full bg-white/10 flex items-center justify-center hover:bg-brand-orange transition-colors">
                <Instagram size={16} />
              </a>
              <a href="#" className="w-8 h-8 rounded-full bg-white/10 flex items-center justify-center hover:bg-brand-orange transition-colors">
                <Facebook size={16} />
              </a>
              <a href="#" className="w-8 h-8 rounded-full bg-white/10 flex items-center justify-center hover:bg-brand-orange transition-colors">
                <Linkedin size={16} />
              </a>
            </div>
          </div>
        </div>

        <div className="border-t border-white/10 pt-4 text-center text-gray-400 text-xs">
          <p>&copy; {new Date().getFullYear()} Multy Digital. Todos os direitos reservados.</p>
        </div>
      </div>
    </footer>
  );
};
EOF

echo "Criando App.tsx..."
cat << 'EOF' > App.tsx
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
EOF

echo "Criando components/GmbExplanation.tsx..."
cat << 'EOF' > components/GmbExplanation.tsx
import React from 'react';
import { Clock, Star, Image, Megaphone, TrendingUp, Search, ArrowLeft } from 'lucide-react';
import { Button } from './Button';
import { Link } from 'react-router-dom';
import { Logo } from './Logo';

export const GmbExplanation: React.FC = () => {
  const openWhatsApp = () => {
    window.open('https://wa.me/5561982768672?text=Ol%C3%A1%2C%20li%20sobre%20a%20import%C3%A2ncia%20do%20Google%20e%20quero%20otimizar%20meu%20perfil!', '_blank');
  };

  return (
    <div className="bg-blue-50 pt-6 min-h-screen">
      
      {/* Custom Navigation for this page */}
      <div className="container mx-auto px-4 flex justify-between items-center mb-8">
        <Link 
          to="/" 
          className="inline-flex items-center text-brand-navy font-bold hover:text-brand-orange transition-colors bg-white px-5 py-2.5 rounded-full shadow-sm hover:shadow-md border border-blue-100"
        >
          <ArrowLeft className="mr-2 h-5 w-5" />
          Voltar para Início
        </Link>

        <div className="scale-75 origin-right hidden md:block opacity-80 hover:opacity-100 transition-opacity">
            <Link to="/">
                <Logo />
            </Link>
        </div>
      </div>

      <section className="pb-20 overflow-hidden">
        <div className="container mx-auto px-4">
          
          {/* Header Section */}
          <div className="max-w-4xl mx-auto text-center mb-16">
            <span className="inline-block py-1 px-3 rounded-full bg-white shadow-sm text-brand-blue text-sm font-bold tracking-wider uppercase mb-4">
              Estratégia Local
            </span>
            <h2 className="text-3xl md:text-4xl font-bold text-brand-navy mb-6">
              A Importância da Otimização Completa do <span className="text-brand-blue">G</span><span className="text-brand-red">o</span><span className="text-brand-yellow">o</span><span className="text-brand-blue">g</span><span className="text-brand-green">l</span><span className="text-brand-red">e</span> Perfil da Empresa
            </h2>
            <p className="text-lg text-gray-600 leading-relaxed">
              Hoje em dia, quando alguém precisa de um produto ou serviço, a primeira atitude costuma ser pesquisar no Google. É nesse momento que o seu perfil se torna a ferramenta mais importante para o seu comércio local.
            </p>
          </div>

          {/* Main Content Grid */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-12 items-center mb-20">
            
            {/* Left Column: Key Points */}
            <div className="space-y-8">
              <div className="flex gap-4">
                <div className="flex-shrink-0 mt-1">
                  <div className="w-12 h-12 rounded-lg bg-white shadow-sm flex items-center justify-center text-brand-red">
                    <Clock className="w-6 h-6" />
                  </div>
                </div>
                <div>
                  <h3 className="text-xl font-bold text-brand-navy mb-2">Informações Corretas e Atualizadas</h3>
                  <p className="text-gray-600">
                    Manter horário, telefone e endereço corretos é vital. Imagine um cliente encontrar sua porta fechada porque o horário estava errado? Um perfil otimizado evita perdas de vendas e frustrações.
                  </p>
                </div>
              </div>

              <div className="flex gap-4">
                <div className="flex-shrink-0 mt-1">
                  <div className="w-12 h-12 rounded-lg bg-white shadow-sm flex items-center justify-center text-brand-yellow">
                    <Star className="w-6 h-6" />
                  </div>
                </div>
                <div>
                  <h3 className="text-xl font-bold text-brand-navy mb-2">O Poder das Avaliações</h3>
                  <p className="text-gray-600">
                    Avaliações são o fator decisivo. Responder a todas (positivas ou negativas) mostra profissionalismo. Clientes confiam em empresas que interagem e possuem boa reputação social.
                  </p>
                </div>
              </div>

              <div className="flex gap-4">
                <div className="flex-shrink-0 mt-1">
                  <div className="w-12 h-12 rounded-lg bg-white shadow-sm flex items-center justify-center text-brand-blue">
                    <Image className="w-6 h-6" />
                  </div>
                </div>
                <div>
                  <h3 className="text-xl font-bold text-brand-navy mb-2">Fotos que Vendem</h3>
                  <p className="text-gray-600">
                    Perfis com fotos reais chamam muito mais atenção. Mostre seu espaço, equipe, produtos e o "antes e depois". Ajude o cliente a se imaginar no seu estabelecimento.
                  </p>
                </div>
              </div>
            </div>

            {/* Right Column: Visual/Additional Context */}
            <div className="relative">
              <div className="absolute inset-0 bg-gradient-to-tr from-white/40 to-white/10 rounded-2xl transform rotate-3"></div>
              <div className="relative bg-white p-8 rounded-2xl shadow-xl border border-blue-100">
                <div className="space-y-8">
                  
                  <div className="flex gap-4">
                    <div className="flex-shrink-0 mt-1">
                      <div className="w-12 h-12 rounded-lg bg-green-50 flex items-center justify-center text-brand-green">
                        <Megaphone className="w-6 h-6" />
                      </div>
                    </div>
                    <div>
                      <h3 className="text-xl font-bold text-brand-navy mb-2">Postagens Estratégicas</h3>
                      <p className="text-gray-600">
                        Funcionam como mini-anúncios gratuitos. Divulgue promoções, novidades e avisos diretamente na busca. Isso mantém o perfil ativo e sinaliza ao Google que o negócio está operando a todo vapor.
                      </p>
                    </div>
                  </div>

                  <div className="flex gap-4">
                    <div className="flex-shrink-0 mt-1">
                      <div className="w-12 h-12 rounded-lg bg-gray-50 flex items-center justify-center text-brand-navy">
                        <TrendingUp className="w-6 h-6" />
                      </div>
                    </div>
                    <div>
                      <h3 className="text-xl font-bold text-brand-navy mb-2">Melhorando a Relevância</h3>
                      <p className="text-gray-600">
                        Otimizar a descrição e usar palavras-chave estratégicas ajuda o Google a entender o que você vende. Isso aumenta drasticamente suas chances de aparecer em buscas como "perto de mim".
                      </p>
                    </div>
                  </div>

                  <div className="pt-4 border-t border-gray-100">
                    <div className="flex items-center gap-3 p-4 bg-blue-50 rounded-lg">
                      <Search className="text-brand-orange w-5 h-5" />
                      <p className="text-sm font-medium text-brand-navy">
                        Resultado: Mais visibilidade, mais cliques e mais clientes na porta.
                      </p>
                    </div>
                  </div>

                </div>
              </div>
            </div>
          </div>

          {/* Conclusion Box */}
          <div className="bg-brand-navy rounded-2xl p-8 md:p-12 text-center relative overflow-hidden shadow-2xl">
            {/* Background decoration */}
            <div className="absolute top-0 right-0 w-64 h-64 bg-white/10 rounded-full blur-3xl transform translate-x-1/2 -translate-y-1/2"></div>
            
            <div className="relative z-10 max-w-3xl mx-auto">
              <h3 className="text-2xl md:text-3xl font-bold text-white mb-6">
                Transforme seu perfil em um Vendedor 24h
              </h3>
              <p className="text-gray-300 mb-8 text-lg leading-relaxed">
                Não deixe seu perfil incompleto ou desatualizado fazer você perder dinheiro. Quem aproveita todo esse potencial sai na frente da concorrência e fortalece sua presença no mercado local.
              </p>
              <Button variant="primary" className="mx-auto text-lg px-8" onClick={openWhatsApp}>
                Quero Otimizar Meu Perfil Agora
              </Button>
            </div>
          </div>

        </div>
      </section>
    </div>
  );
};
EOF

echo "Criando components/WebDesignExplanation.tsx..."
cat << 'EOF' > components/WebDesignExplanation.tsx
import React from 'react';
import { Search, MousePointerClick, Users, Layout, ShieldCheck, ArrowRight, ArrowLeft, Smartphone } from 'lucide-react';
import { Button } from './Button';
import { Link } from 'react-router-dom';
import { Logo } from './Logo';

export const WebDesignExplanation: React.FC = () => {
  const openWhatsApp = () => {
    window.open('https://wa.me/5561982768672?text=Ol%C3%A1%2C%20li%20sobre%20Landing%20Pages%20e%20quero%20vender%20mais%20na%20internet!', '_blank');
  };

  return (
    <div className="bg-orange-50 pt-6 min-h-screen">
      
      {/* Custom Navigation for this page */}
      <div className="container mx-auto px-4 flex justify-between items-center mb-8">
        <Link 
          to="/" 
          className="inline-flex items-center text-brand-navy font-bold hover:text-brand-orange transition-colors bg-white px-5 py-2.5 rounded-full shadow-sm hover:shadow-md border border-orange-100"
        >
          <ArrowLeft className="mr-2 h-5 w-5" />
          Voltar para Início
        </Link>

        <div className="scale-75 origin-right hidden md:block opacity-80 hover:opacity-100 transition-opacity">
            <Link to="/">
                <Logo />
            </Link>
        </div>
      </div>

      <section className="pb-20 overflow-hidden">
        <div className="container mx-auto px-4">
          
          {/* Header Section */}
          <div className="max-w-4xl mx-auto text-center mb-16">
            <span className="inline-block py-1 px-3 rounded-full bg-white shadow-sm text-brand-orange text-sm font-bold tracking-wider uppercase mb-4">
              Conversão & Vendas
            </span>
            <h2 className="text-3xl md:text-4xl font-bold text-brand-navy mb-6">
              Landing Page ou Mini Site: <br/>
              <span className="text-brand-orange">Sua Máquina de Vendas Local</span>
            </h2>
            <p className="text-lg text-gray-600 leading-relaxed">
              Hoje, a maioria dos clientes começa a jornada de compra no Google. Antes de ligar ou visitar, as pessoas pesquisam. É nesse cenário que uma landing page bem estruturada se torna uma ferramenta poderosa para o comércio local.
            </p>
          </div>

          {/* Main Content Grid */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-12 items-center mb-20">
            
            {/* Left Column: Key Points */}
            <div className="space-y-8">
              
              {/* Point 1 */}
              <div className="flex gap-4">
                <div className="flex-shrink-0 mt-1">
                  <div className="w-12 h-12 rounded-lg bg-white shadow-sm flex items-center justify-center text-brand-blue">
                    <Search className="w-6 h-6" />
                  </div>
                </div>
                <div>
                  <h3 className="text-xl font-bold text-brand-navy mb-2">Visibilidade no Google</h3>
                  <p className="text-gray-600">
                    Quando a página é otimizada com palavras-chave locais (ex: "eletricista no bairro X"), o Google entende sua relevância. Isso aumenta as chances de aparecer para pessoas próximas prontas para comprar.
                  </p>
                </div>
              </div>

              {/* Point 2 */}
              <div className="flex gap-4">
                <div className="flex-shrink-0 mt-1">
                  <div className="w-12 h-12 rounded-lg bg-white shadow-sm flex items-center justify-center text-brand-orange">
                    <MousePointerClick className="w-6 h-6" />
                  </div>
                </div>
                <div>
                  <h3 className="text-xl font-bold text-brand-navy mb-2">Foco Total na Conversão</h3>
                  <p className="text-gray-600">
                    Diferente de sites complexos, aqui o objetivo é um só: converter. Botões como "Chamar no WhatsApp" ou "Como chegar" ficam visíveis e fáceis de usar, especialmente no celular.
                  </p>
                </div>
              </div>

              {/* Point 3 */}
              <div className="flex gap-4">
                <div className="flex-shrink-0 mt-1">
                  <div className="w-12 h-12 rounded-lg bg-white shadow-sm flex items-center justify-center text-brand-yellow">
                    <Users className="w-6 h-6" />
                  </div>
                </div>
                <div>
                  <h3 className="text-xl font-bold text-brand-navy mb-2">Prova Social</h3>
                  <p className="text-gray-600">
                    Incluir avaliações e depoimentos quebra objeções. Mostrar que você já atendeu outras pessoas da região com qualidade gera a confiança necessária para o cliente fechar negócio.
                  </p>
                </div>
              </div>
            </div>

            {/* Right Column: Visual/Additional Context */}
            <div className="relative">
              <div className="absolute inset-0 bg-gradient-to-tr from-brand-orange/20 to-brand-navy/5 rounded-2xl transform -rotate-2"></div>
              <div className="relative bg-white p-8 rounded-2xl shadow-xl border border-orange-100">
                <div className="space-y-8">
                  
                  {/* Visual Point 1 */}
                  <div className="flex gap-4">
                    <div className="flex-shrink-0 mt-1">
                      <div className="w-12 h-12 rounded-lg bg-green-50 flex items-center justify-center text-brand-green">
                        <Layout className="w-6 h-6" />
                      </div>
                    </div>
                    <div>
                      <h3 className="text-xl font-bold text-brand-navy mb-2">Integração com Google Perfil</h3>
                      <p className="text-gray-600">
                        A página trabalha junto com seu Perfil da Empresa. O perfil atrai na busca local, e a Landing Page aprofunda a informação e conduz à venda. É a combinação perfeita.
                      </p>
                    </div>
                  </div>

                  {/* Visual Point 2 */}
                  <div className="flex gap-4">
                    <div className="flex-shrink-0 mt-1">
                      <div className="w-12 h-12 rounded-lg bg-gray-50 flex items-center justify-center text-brand-navy">
                        <ShieldCheck className="w-6 h-6" />
                      </div>
                    </div>
                    <div>
                      <h3 className="text-xl font-bold text-brand-navy mb-2">Controle da Comunicação</h3>
                      <p className="text-gray-600">
                        Diferente das redes sociais, a Landing Page é um ativo seu. Ela funciona 24h por dia como um vendedor digital, sem depender de algoritmos para alcançar seu cliente.
                      </p>
                    </div>
                  </div>

                  <div className="pt-4 border-t border-gray-100">
                    <div className="flex items-center gap-3 p-4 bg-orange-50 rounded-lg">
                      <Smartphone className="text-brand-orange w-5 h-5" />
                      <p className="text-sm font-medium text-brand-navy">
                        Exemplo Prático: Uma pizzaria com cardápio resumido e botão direto para o WhatsApp vende muito mais rápido.
                      </p>
                    </div>
                  </div>

                </div>
              </div>
            </div>
          </div>

          {/* Conclusion Box */}
          <div className="bg-brand-navy rounded-2xl p-8 md:p-12 text-center relative overflow-hidden shadow-2xl">
            {/* Background decoration */}
            <div className="absolute top-0 left-0 w-64 h-64 bg-brand-orange/20 rounded-full blur-3xl transform -translate-x-1/2 -translate-y-1/2"></div>
            
            <div className="relative z-10 max-w-3xl mx-auto">
              <h3 className="text-2xl md:text-3xl font-bold text-white mb-6">
                Transforme visitas em vendas hoje mesmo
              </h3>
              <p className="text-gray-300 mb-8 text-lg leading-relaxed">
                Em resumo, uma landing page otimizada ajuda o comércio local a ser encontrado, gerar confiança e vender. É uma solução prática e acessível para crescer estrategicamente no digital.
              </p>
              <Button variant="primary" className="mx-auto text-lg px-8" onClick={openWhatsApp}>
                Quero Minha Landing Page
                <ArrowRight className="ml-2 w-5 h-5" />
              </Button>
            </div>
          </div>

        </div>
      </section>
    </div>
  );
};
EOF

echo "Criando .gitignore..."
cat << 'EOF' > .gitignore
# Dependencies
node_modules
.pnp
.pnp.js

# Testing
coverage

# Production
build
dist

# Misc
.DS_Store
.env
.env.local
.env.development.local
.env.test.local
.env.production.local

# Logs
npm-debug.log*
yarn-debug.log*
yarn-error.log*
EOF

echo "Todos os arquivos foram criados com sucesso!"
