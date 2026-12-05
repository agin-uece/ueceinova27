import Link from 'next/link';
import { Users, Rocket, Beaker, Gamepad2, Briefcase, Mail, ArrowRight, ArrowUpRight, ChevronDown } from 'lucide-react';
import { HoverCircleTitle } from './home/HoverCircleTitle';
import { AcessarPlataformaLink } from './AcessarPlataformaLink';

// Array de dados centralizado
const EXPLORE_ITEMS = [
  {
    title: "Talentos e Pesquisadores",
    description: "Conheça as mentes brilhantes e especialistas da UECE que estão impulsionando a pesquisa e a inovação tecnológica.",
    link: "/pessoas/pesquisar",
    icon: Users,
  },
  {
    title: "Startups e Empresas",
    description: "Explore o ecossistema de negócios, spin-offs e empresas com DNA UECE que transformam pesquisa em impacto no mercado.",
    link: "/startups/pesquisar",
    icon: Rocket,
  },
  {
    title: "Laboratórios",
    description: "Espaços de pesquisa e infraestrutura de ponta que fortalecem o desenvolvimento científico, acadêmico e social.",
    link: "/laboratorios/pesquisar",
    icon: Beaker,
  },
  {
    title: "Catálogo de Jogos",
    description: "De jogos de tabuleiro a projetos digitais onde a nossa comunidade atua como criadores, idealizadores ou colaboradores.",
    link: "/jogos/pesquisar",
    icon: Gamepad2,
  },
  {
    title: "Serviços Oferecidos",
    description: "Conheça o portfólio de serviços tecnológicos e consultorias de alto nível prestados pela nossa comunidade acadêmica.",
    link: "/servicos/pesquisar",
    icon: Briefcase,
  },
  {
    title: "Contato e Suporte",
    description: "Fale com a Agência de Inovação (AGIN) para parcerias, dúvidas ou suporte sobre o ecossistema.",
    link: "/contato",
    icon: Mail,
  }
];

export function ExploreSection() {
  return (
    <section className="relative w-full overflow-hidden bg-purple-950 text-white">

      {/* Manchas de luz desfocadas, flutuando devagar */}
      <div className="pointer-events-none absolute inset-0 z-0">
        <div className="absolute -top-1/4 left-[10%] w-[55vw] max-w-[760px] aspect-square rounded-full bg-purple-600/25 blur-[140px] animate-drift" />
        <div className="absolute top-[20%] -right-[10%] w-[45vw] max-w-[620px] aspect-square rounded-full bg-orange-500/10 blur-[140px] animate-drift-slow" />
      </div>

      {/* HERO */}
      <div className="relative z-10 min-h-[calc(100svh-4rem)] max-w-5xl mx-auto px-6 flex flex-col items-center justify-center text-center">
        <span
          className="animate-fade-up text-xs uppercase tracking-[0.3em] text-white/50"
          style={{ animationDelay: '0.1s' }}
        >
          Ecossistema Inova UECE
        </span>

        <div className="animate-fade-up mt-8" style={{ animationDelay: '0.25s' }}>
          <HoverCircleTitle
            text="Explore nossa rede de inovação"
            className="text-5xl md:text-7xl font-bold tracking-tight leading-[1.1]"
            radius={46}
          />
        </div>

        <p
          className="animate-fade-up mt-8 max-w-xl text-base md:text-lg text-white/55 leading-relaxed"
          style={{ animationDelay: '0.4s' }}
        >
          Tudo o que é produzido, desenvolvido e fomentado pela Agência de Inovação da UECE em um só lugar.
        </p>

        <a
          href="#explorar"
          className="animate-fade-up group mt-16 inline-flex flex-col items-center gap-2 text-xs uppercase tracking-[0.25em] text-white/40 hover:text-white transition-colors"
          style={{ animationDelay: '0.6s' }}
        >
          Explorar
          <ChevronDown size={18} className="animate-bounce group-hover:text-orange-400 transition-colors" />
        </a>
      </div>

      {/* CATÁLOGOS */}
      <div id="explorar" className="relative z-10 max-w-6xl mx-auto px-6 pb-28 scroll-mt-16">
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 border-t border-l border-white/10">
          {EXPLORE_ITEMS.map((item, index) => {
            const Icone = item.icon;
            // Para links externos como mailto, não precisamos que o Next.js faça o prefetch
            const isExternal = item.link.startsWith('http') || item.link.startsWith('mailto');

            return (
              <Link
                href={item.link}
                key={item.title}
                className="animate-fade-up group relative border-r border-b border-white/10 p-8 md:p-10 flex flex-col text-left transition-colors duration-500 hover:bg-white/[0.03] focus-visible:outline-none focus-visible:bg-white/[0.05]"
                style={{ animationDelay: `${0.1 + index * 0.08}s` }}
                {...(isExternal ? { target: "_blank", rel: "noopener noreferrer" } : {})}
              >
                {/* Traço laranja que cresce no topo ao passar o mouse */}
                <span className="pointer-events-none absolute left-0 top-0 h-px w-0 bg-orange-400 transition-all duration-500 group-hover:w-full" />

                <Icone size={22} strokeWidth={1.25} className="text-white/40 group-hover:text-orange-400 transition-colors duration-500 mb-10" />

                <h3 className="text-lg font-semibold text-white mb-3">
                  {item.title}
                </h3>

                <p className="text-white/45 leading-relaxed text-sm flex-1 mb-8">
                  {item.description}
                </p>

                <span className="inline-flex items-center gap-2 text-xs uppercase tracking-[0.2em] text-white/40 group-hover:text-orange-400 transition-colors duration-500">
                  {item.title === "Contato e Suporte" ? "Falar conosco" : "Explorar"}
                  <ArrowRight size={14} className="transition-transform duration-500 group-hover:translate-x-1" />
                </span>
              </Link>
            );
          })}
        </div>

        {/* CALL TO ACTION PARA O PAINEL DE GESTÃO */}
        <div className="mt-20 flex flex-col md:flex-row items-center justify-between gap-6 text-center md:text-left">
          <div>
            <h4 className="text-xl font-semibold text-white">Faz parte da UECE?</h4>
            <p className="text-white/45 text-sm mt-1">Cadastre suas pesquisas, laboratórios ou empresas no nosso ecossistema.</p>
          </div>
          <div className="flex flex-col sm:flex-row items-center gap-6 shrink-0">
            <a
              href="https://www.uece.br/agin/"
              target="_blank"
              rel="noopener noreferrer"
              className="group inline-flex items-center gap-1.5 text-sm text-white/60 hover:text-white transition-colors"
            >
              Site oficial da AGIN
              <ArrowUpRight size={15} className="transition-transform group-hover:translate-x-0.5 group-hover:-translate-y-0.5" />
            </a>
            <AcessarPlataformaLink
              className="inline-flex items-center justify-center bg-orange-500 hover:bg-orange-600 text-white text-sm font-medium py-3 px-7 rounded-full transition-colors"
            >
              Acessar Plataforma
            </AcessarPlataformaLink>
          </div>
        </div>
      </div>
    </section>
  );
}
