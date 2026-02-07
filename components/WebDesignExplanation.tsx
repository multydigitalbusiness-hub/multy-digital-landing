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
