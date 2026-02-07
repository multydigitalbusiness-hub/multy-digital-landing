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
