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
