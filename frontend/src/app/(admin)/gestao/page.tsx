"use client";

import { apiFetch } from "@/lib/api";

import { useEffect, useState, useRef } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import {
  Search, ChevronRight, Compass, ShieldCheck, Users, Rocket, Beaker,
  Gamepad2, Briefcase, UserPlus, FolderPlus, Sparkles, X, ArrowUpRight, LogIn
} from "lucide-react";

interface User {
  nome: string;
  email: string;
  role: string;
}

interface MenuRouteDTO {
  titulo: string;
  tag: string;
  rota: string;
  icone: string;
}

const ICONS_MAP: Record<string, any> = {
  ShieldCheck,
  Users,
  Rocket,
  Beaker,
  Gamepad2,
  Briefcase,
  UserPlus,
  FolderPlus
};

function obterIniciais(nome: string): string {
  const partes = nome.trim().split(/\s+/).filter(Boolean);
  if (partes.length === 0) return "U";
  if (partes.length === 1) return partes[0].slice(0, 2).toUpperCase();
  return (partes[0][0] + partes[partes.length - 1][0]).toUpperCase();
}

export default function GestaoDashboard() {
  const router = useRouter();
  const [user, setUser] = useState<User | null>(null);

  const [busca, setBusca] = useState("");
  const [rotasPermitidas, setRotasPermitidas] = useState<MenuRouteDTO[]>([]);
  const [mostrarDropdown, setMostrarDropdown] = useState(false);
  const [isLoading, setIsLoading] = useState(true);
  const dropdownRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const userDataStr = localStorage.getItem("userData");
    const token = localStorage.getItem("userToken");
    if (userDataStr) setUser(JSON.parse(userDataStr));

    const carregarRotas = async () => {
      try {
        const res = await apiFetch(`${process.env.NEXT_PUBLIC_API_URL}/menu/permitidas`, {
          headers: token ? { Authorization: `Bearer ${token}` } : {}
        });

        if (res.ok) {
          const data = await res.json();
          setRotasPermitidas(Array.isArray(data) ? data : []);
        }
      } catch (error) {
        console.error("Erro ao buscar rotas:", error);
      } finally {
        setIsLoading(false);
      }
    };

    carregarRotas();

    const handleClickOutside = (event: MouseEvent) => {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target as Node)) {
        setMostrarDropdown(false);
      }
    };

    document.addEventListener("mousedown", handleClickOutside);
    return () => document.removeEventListener("mousedown", handleClickOutside);
  }, []);

  const rotasVisiveis = rotasPermitidas.filter((opcao) => {
    if (!user) {
      const rotaLower = opcao.rota.toLowerCase();
      const tituloLower = opcao.titulo.toLowerCase();
      if (
        rotaLower.startsWith("/admin") ||
        rotaLower.includes("/admin/") ||
        tituloLower.includes("dashboard")
      ) {
        return false;
      }
    }
    return true;
  });

  const opcoesFiltradas = rotasVisiveis.filter((opcao) => {
    const termo = busca.toLowerCase();
    return opcao.titulo.toLowerCase().includes(termo) || opcao.tag.toLowerCase().includes(termo);
  });

  const handleSelecionarOpcao = (route: string) => {
    setMostrarDropdown(false);
    setBusca("");
    router.push(route);
  };

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    if (!busca.trim()) return;
    if (opcoesFiltradas.length > 0) {
      handleSelecionarOpcao(opcoesFiltradas[0].rota);
    }
  };

  const isAdmin = user?.role === "ADMIN";
  const placeholderBusca = isLoading
    ? "Carregando atalhos..."
    : user
    ? "Ex: Startups, Laboratórios, Novo cadastro..."
    : "Ex: Startups, Laboratórios, Talentos, Serviços...";

  return (
    <div className="max-w-5xl mx-auto px-4 sm:px-6 lg:px-8 py-6 sm:py-8 space-y-6">
      {/* HERO / BOAS-VINDAS */}
      <section className="relative overflow-hidden rounded-3xl bg-slate-950 text-white shadow-xl shadow-slate-900/10 border border-slate-800/80 p-7 sm:p-9">
        {/* Grade tecnológica sutil + brilhos em roxo e laranja */}
        <div
          className="pointer-events-none absolute inset-0 opacity-[0.07]"
          style={{
            backgroundImage:
              "radial-gradient(circle at 1px 1px, rgb(255 255 255) 1px, transparent 0)",
            backgroundSize: "24px 24px"
          }}
        />
        <div className="pointer-events-none absolute -top-24 -right-16 w-72 h-72 rounded-full bg-purple-600/25 blur-3xl" />
        <div className="pointer-events-none absolute -bottom-28 left-1/4 w-72 h-72 rounded-full bg-orange-500/20 blur-3xl" />

        <div className="relative z-10 flex flex-col lg:flex-row items-start lg:items-center justify-between gap-6">
          <div className="flex items-start sm:items-center gap-4 sm:gap-5 min-w-0">
            <div className="w-13 h-13 sm:w-15 sm:h-15 rounded-2xl bg-gradient-to-br from-orange-500 to-purple-600 text-white font-black text-lg flex items-center justify-center shadow-lg shadow-purple-950/40 ring-1 ring-white/20 shrink-0">
              {user ? obterIniciais(user.nome) : <Sparkles size={24} />}
            </div>

            <div className="min-w-0 space-y-1.5">
              <div className="inline-flex items-center gap-2 text-[11px] font-bold uppercase tracking-[0.2em] text-orange-400">
                <span className="w-1.5 h-1.5 rounded-full bg-orange-400" />
                Ecossistema Inova UECE
              </div>
              <h2 className="text-2xl sm:text-3xl font-black tracking-tight text-white break-words">
                {user ? `Olá, ${user.nome}` : "Bem-vindo ao Inova UECE"}
              </h2>
              <p className="text-sm text-slate-300/90 max-w-xl leading-relaxed">
                {user
                  ? "Acesse rapidamente os módulos de gestão, dados e cadastros disponíveis para o seu perfil."
                  : "Explore startups, laboratórios, talentos e projetos desenvolvidos na universidade."}
              </p>
            </div>
          </div>

          <div className="flex flex-col items-start lg:items-end gap-2 shrink-0 w-full lg:w-auto pt-4 lg:pt-0 border-t lg:border-t-0 border-white/10">
            {user ? (
              <>
                <span
                  className={`inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full text-[11px] font-bold uppercase tracking-widest border ${
                    isAdmin
                      ? "bg-red-500/15 text-red-200 border-red-400/30"
                      : "bg-sky-500/15 text-sky-200 border-sky-400/30"
                  }`}
                >
                  <span
                    className={`w-2 h-2 rounded-full ${
                      isAdmin ? "bg-red-400" : "bg-sky-400"
                    }`}
                  />
                  {user.role}
                </span>
                <p className="text-xs font-medium text-slate-400 break-all">{user.email}</p>
              </>
            ) : (
              <Link
                href="/login"
                className="inline-flex items-center justify-center gap-2 px-5 py-2.5 bg-white hover:bg-orange-50 text-slate-950 text-xs font-extrabold uppercase tracking-widest rounded-xl shadow-md transition-all"
              >
                <LogIn size={15} />
                Fazer Login
              </Link>
            )}
          </div>
        </div>
      </section>

      {/* CENTRAL DE NAVEGAÇÃO RÁPIDA */}
      <section className="bg-white px-5 py-8 sm:px-10 sm:py-10 rounded-3xl shadow-sm border border-slate-200/80 relative overflow-visible">
        <div className="max-w-2xl mx-auto text-center">
          <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-purple-50 border border-purple-200/70 text-purple-700 text-[11px] font-bold uppercase tracking-widest mb-4">
            <Compass size={13} />
            Acesso Direto
          </div>

          <h3 className="text-xl sm:text-2xl font-black text-slate-900 tracking-tight mb-1.5">
            Para onde você quer ir?
          </h3>
          <p className="text-slate-500 text-sm mb-6">
            Pesquise por módulo ou selecione um dos atalhos abaixo.
          </p>

          {/* BARRA DE BUSCA */}
          <div className="w-full relative" ref={dropdownRef}>
            <form onSubmit={handleSubmit} className="relative z-20">
              <div className="relative flex items-center bg-slate-50 border border-slate-200 rounded-2xl p-1.5 focus-within:border-purple-600 focus-within:bg-white focus-within:ring-4 focus-within:ring-purple-600/10 transition-all shadow-2xs">
                <Search className="text-slate-400 ml-3 shrink-0" size={19} />
                <input
                  type="text"
                  value={busca}
                  onChange={(e) => {
                    setBusca(e.target.value);
                    setMostrarDropdown(true);
                  }}
                  onFocus={() => setMostrarDropdown(true)}
                  disabled={isLoading}
                  placeholder={placeholderBusca}
                  className="w-full min-w-0 bg-transparent outline-none px-3 py-3 text-slate-800 text-sm sm:text-base placeholder:text-slate-400 disabled:opacity-50"
                />

                {busca.length > 0 && !isLoading && (
                  <button
                    type="button"
                    onClick={() => setBusca("")}
                    className="p-2 mr-1 text-slate-400 hover:text-slate-600 hover:bg-slate-100 rounded-xl transition-colors shrink-0"
                    title="Limpar busca"
                  >
                    <X size={16} />
                  </button>
                )}

                <button
                  type="submit"
                  disabled={isLoading || !busca.trim()}
                  className="bg-slate-950 hover:bg-purple-700 text-white px-5 sm:px-6 py-3 rounded-xl font-bold tracking-widest uppercase text-xs transition-all shrink-0 disabled:opacity-35 disabled:cursor-not-allowed disabled:hover:bg-slate-950 cursor-pointer"
                >
                  Acessar
                </button>
              </div>
            </form>

            {/* DROPDOWN COM RESULTADOS */}
            {mostrarDropdown && busca.length > 0 && !isLoading && (
              <div className="absolute top-[110%] left-0 right-0 bg-white border border-slate-200 rounded-2xl shadow-2xl shadow-slate-900/10 overflow-hidden z-30 animate-in fade-in zoom-in-95 duration-150 text-left">
                {opcoesFiltradas.length > 0 ? (
                  <ul className="max-h-80 overflow-y-auto divide-y divide-slate-100 py-1.5">
                    {opcoesFiltradas.map((opcao, index) => {
                      const Icone = ICONS_MAP[opcao.icone] || ChevronRight;

                      return (
                        <li key={index}>
                          <button
                            type="button"
                            onClick={() => handleSelecionarOpcao(opcao.rota)}
                            className="w-full px-5 py-3.5 hover:bg-purple-50/60 flex items-center gap-4 group transition-colors cursor-pointer"
                          >
                            <div className="w-10 h-10 shrink-0 bg-purple-50 text-purple-700 border border-purple-100 rounded-xl flex items-center justify-center group-hover:bg-purple-700 group-hover:text-white group-hover:border-purple-700 transition-colors">
                              <Icone size={18} />
                            </div>
                            <div className="flex-1 min-w-0 text-left">
                              <span className="block text-sm font-bold text-slate-800 group-hover:text-purple-800 transition-colors leading-snug">
                                {opcao.titulo}
                              </span>
                              <span className="block text-[10px] font-bold uppercase tracking-widest text-slate-400 mt-0.5">
                                {opcao.tag}
                              </span>
                            </div>
                            <ChevronRight
                              size={16}
                              className="text-slate-300 group-hover:text-purple-600 group-hover:translate-x-0.5 transition-all shrink-0"
                            />
                          </button>
                        </li>
                      );
                    })}
                  </ul>
                ) : (
                  <div className="px-6 py-10 text-center text-slate-500">
                    <Search size={26} className="mx-auto mb-3 text-slate-300" />
                    <p className="text-sm font-medium">
                      Nenhum atalho encontrado para &ldquo;
                      <span className="font-bold text-slate-900">{busca}</span>&rdquo;.
                    </p>
                  </div>
                )}
              </div>
            )}
          </div>
        </div>

        {/* GRADE DE ATALHOS (2 COLUNAS PARA NUNCA CORTAR TEXTOS) */}
        <div className="mt-9 pt-7 border-t border-slate-100">
          <div className="flex items-center justify-between mb-4 px-1">
            <span className="text-[11px] font-extrabold uppercase tracking-[0.18em] text-slate-400">
              Atalhos Disponíveis
            </span>
            {!isLoading && rotasVisiveis.length > 0 && (
              <span className="text-xs font-semibold text-slate-400">
                {rotasVisiveis.length} {rotasVisiveis.length === 1 ? "módulo" : "módulos"}
              </span>
            )}
          </div>

          {isLoading ? (
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3.5">
              {[...Array(6)].map((_, i) => (
                <div
                  key={i}
                  className="h-20 rounded-2xl bg-slate-100/80 animate-pulse border border-slate-100"
                />
              ))}
            </div>
          ) : rotasVisiveis.length > 0 ? (
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3.5 text-left">
              {rotasVisiveis.slice(0, 6).map((opcao, index) => {
                const Icone = ICONS_MAP[opcao.icone] || ChevronRight;
                return (
                  <button
                    key={index}
                    type="button"
                    onClick={() => handleSelecionarOpcao(opcao.rota)}
                    className="group p-4 sm:p-5 rounded-2xl bg-slate-50/70 hover:bg-white border border-slate-200/80 hover:border-purple-300 hover:shadow-lg hover:shadow-purple-950/5 flex items-center gap-4 transition-all cursor-pointer min-w-0"
                  >
                    <div className="w-11 h-11 rounded-xl bg-white border border-slate-200/80 text-purple-700 flex items-center justify-center shrink-0 group-hover:bg-purple-700 group-hover:text-white group-hover:border-purple-700 transition-colors shadow-2xs">
                      <Icone size={20} />
                    </div>
                    <div className="min-w-0 flex-1">
                      <span className="block text-sm font-bold text-slate-800 group-hover:text-purple-800 leading-snug break-words transition-colors">
                        {opcao.titulo}
                      </span>
                      <span className="inline-block text-[10px] font-bold uppercase tracking-widest text-slate-400 mt-1">
                        {opcao.tag}
                      </span>
                    </div>
                    <ArrowUpRight
                      size={17}
                      className="text-slate-300 group-hover:text-purple-600 group-hover:translate-x-0.5 group-hover:-translate-y-0.5 transition-all shrink-0"
                    />
                  </button>
                );
              })}
            </div>
          ) : (
            <p className="text-sm text-slate-400 py-4 text-center">
              Nenhum atalho disponível para o seu perfil no momento.
            </p>
          )}
        </div>
      </section>
    </div>
  );
}