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
