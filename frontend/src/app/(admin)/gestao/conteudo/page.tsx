"use client";

import { useEffect, useState } from "react";
import Link from "next/link";
import {
  Gamepad2, Beaker, Users, Rocket, Shield, Wrench,
  Search, PlusCircle, LayoutDashboard
} from "lucide-react";
import { HeroSearch } from "@/components/features/HeroSearch";

export default function GerenciarConteudoPage() {
  const [userRole, setUserRole] = useState("");

  useEffect(() => {
    const token = localStorage.getItem("userToken");
    const userDataStr = localStorage.getItem("userData");
    if (token && userDataStr) {
      try {
        const role = JSON.parse(userDataStr).role || "";
        setUserRole(role.toUpperCase());
      } catch {
        setUserRole("");
      }
    }
  }, []);

  const isGestor = userRole === "ADMIN" || userRole === "PROFESSOR";

  const modulos = [
    {
      titulo: "Jogos",
      descricao: "Catálogo de jogos digitais desenvolvidos no ecossistema.",
      icone: Gamepad2,
      cor: "text-modulo-jogos",
      corBg: "bg-modulo-jogos-bg",
      linkPesquisar: "/jogos/pesquisar",
      linkCadastrar: "/admin/jogos/cadastrar",
      permitidoProfessor: true,
    },
    {
      titulo: "Laboratórios",
      descricao: "Espaços de pesquisa, infraestrutura e grupos acadêmicos.",
      icone: Beaker,
      cor: "text-modulo-laboratorios",
      corBg: "bg-modulo-laboratorios-bg",
      linkPesquisar: "/laboratorios/pesquisar",
      linkCadastrar: "/admin/laboratorios/cadastrar",
      permitidoProfessor: true,
    },
    {
      titulo: "Pessoas",
      descricao: "Pesquisadores, docentes, discentes e talentos da UECE.",
      icone: Users,
      cor: "text-modulo-pessoas",
      corBg: "bg-modulo-pessoas-bg",
      linkPesquisar: "/pessoas/pesquisar",
      linkCadastrar: "/admin/pessoas/cadastrar",
      permitidoProfessor: true,
    },
    {
      titulo: "Startups / Empresas",
      descricao: "Empresas incubadas, associadas e spin-offs tecnológicas.",
      icone: Rocket,
      cor: "text-modulo-startups",
      corBg: "bg-modulo-startups-bg",
      linkPesquisar: "/startups/pesquisar",
      linkCadastrar: "/admin/startups/cadastrar",
      permitidoProfessor: false,
    },
    {
      titulo: "Proteções (PI)",
      descricao: "Patentes, registros de software e propriedade intelectual.",
      icone: Shield,
      cor: "text-modulo-protecoes",
      corBg: "bg-modulo-protecoes-bg",
      linkPesquisar: "/protecoes/pesquisar",
      linkCadastrar: "/admin/protecoes/cadastrar",
      permitidoProfessor: false,
    },
    {
      titulo: "Serviços",
      descricao: "Consultorias, ensaios e serviços tecnológicos ofertados.",
      icone: Wrench,
      cor: "text-modulo-servicos",
      corBg: "bg-modulo-servicos-bg",
      linkPesquisar: "/servicos/pesquisar",
      linkCadastrar: "/admin/servicos/cadastrar",
      permitidoProfessor: false,
    },
  ];

  const podeCadastrar = (modulo: typeof modulos[0]) => {
    if (userRole === "ADMIN") return true;
    if (userRole === "PROFESSOR" && modulo.permitidoProfessor) return true;
    return false;
  };

  return (
    <div className="w-full max-w-6xl mx-auto py-4 space-y-8">
      {/* CABEÇALHO */}
      <div className="flex items-center gap-4">
        <div className="p-3 bg-orange-50 text-orange-600 rounded-2xl border border-orange-100 shrink-0">
          {isGestor ? <LayoutDashboard size={26} /> : <Search size={26} />}
        </div>
        <div>
          <h1 className="text-2xl sm:text-3xl font-black text-slate-900 tracking-tight">
            {isGestor ? "Gerenciar Conteúdos" : "Explorar Conteúdos"}
          </h1>
          <p className="text-slate-500 text-sm mt-0.5">
            {isGestor
              ? "Pesquise, consulte e administre os módulos da plataforma Inova UECE."
              : "Busque e conheça os projetos, laboratórios e iniciativas da plataforma Inova UECE."}
          </p>
        </div>
      </div>

      {/* BARRA DE BUSCA GLOBAL */}
      <div className="w-full">
        <HeroSearch />
      </div>

      {/* GRID DE MÓDULOS */}
      <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-5">
        {modulos.map((mod, index) => {
          const liberado = podeCadastrar(mod);

          return (
            <div
              key={index}
              className="bg-white p-6 rounded-3xl shadow-xs border border-slate-200/80 hover:shadow-md hover:border-slate-300/80 transition-all flex flex-col justify-between gap-6"
            >
              {/* TOPO DO CARD */}
              <div className="flex items-start gap-4">
                <div
                  className={`w-13 h-13 ${mod.corBg} ${mod.cor} rounded-2xl flex items-center justify-center shrink-0`}
                >
                  <mod.icone size={26} />
                </div>
                <div className="min-w-0">
                  <h4 className="text-base font-extrabold text-slate-900 leading-snug">
                    {mod.titulo}
                  </h4>
                  <p className="text-xs text-slate-500 mt-1 leading-relaxed">
                    {mod.descricao}
                  </p>
                </div>
              </div>

              {/* AÇÕES */}
              <div className="space-y-2">
                <div className="flex items-center gap-2.5">
                  <Link
                    href={mod.linkPesquisar}
                    className="flex-1 flex items-center justify-center gap-1.5 px-3 py-2.5 bg-slate-50 hover:bg-slate-100 text-slate-700 rounded-xl font-bold text-xs transition-colors border border-slate-200/80 uppercase tracking-wide whitespace-nowrap"
                  >
                    <Search size={14} className="shrink-0" />
                    Pesquisar
                  </Link>

                  {liberado && (
                    <Link
                      href={mod.linkCadastrar}
                      className="flex-1 flex items-center justify-center gap-1.5 px-3 py-2.5 bg-orange-50 hover:bg-orange-500 text-orange-600 hover:text-white rounded-xl font-bold text-xs transition-colors border border-orange-100 hover:border-orange-500 uppercase tracking-wide whitespace-nowrap"
                    >
                      <PlusCircle size={14} className="shrink-0" />
                      Novo
                    </Link>
                  )}
                </div>

                {!liberado && userRole === "PROFESSOR" && (
                  <p className="text-[11px] text-slate-400 text-center font-medium">
                    Apenas consulta para o seu perfil
                  </p>
                )}
              </div>
            </div>
          );
        })}
      </div>
    </div>
  );
}