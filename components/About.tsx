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
