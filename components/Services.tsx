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
