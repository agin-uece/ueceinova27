'use client';

import { useState, useEffect } from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import Image from 'next/image';
import { User, ArrowLeft } from 'lucide-react';
import { clearSession, isTokenExpired } from '@/lib/auth';

export function Header() {
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false);
  const [isLoggedIn, setIsLoggedIn] = useState(false);
  const [userName, setUserName] = useState("");
  const pathname = usePathname();

  // Na tela de login (entrar, cadastrar, esqueci minha senha e redefinição) o botão não faz sentido
  const isTelaLogin = pathname === '/login' || pathname?.startsWith('/login/');

  const toggleMenu = () => setIsMobileMenuOpen(!isMobileMenuOpen);
  const closeMenu = () => setIsMobileMenuOpen(false);

  useEffect(() => {
    const token = localStorage.getItem("userToken");
    const userString = localStorage.getItem("userData");

    // Nas páginas públicas, token expirado só encerra a sessão (sem redirecionar)
    if (token && isTokenExpired(token)) {
      clearSession();
      return;
    }

    setIsLoggedIn(!!token);

    if (userString) {
      try {
        const userObj = JSON.parse(userString);
        if (userObj.nome) {
          const nomeAmigavel = userObj.nome.includes('@')
            ? userObj.nome.split('@')[0]
            : userObj.nome.split(' ')[0];

          setUserName(nomeAmigavel);
        }
      } catch (error) {
        console.error("Erro ao ler dados do usuário do localStorage:", error);
      }
    }
  }, []);

  return (
    <header className="bg-purple-950/85 backdrop-blur-xl fixed top-0 left-0 w-full z-50 border-b border-white/10">
      {/* Linha de luz sutil na base da barra */}
      <div className="pointer-events-none absolute inset-x-0 bottom-0 h-px bg-gradient-to-r from-transparent via-orange-400/50 to-transparent" />
      <div className="w-full max-w-7xl mx-auto px-4 md:px-6 h-16 flex items-center justify-between">
        <div className="flex items-center space-x-3">
          <Link href="/" onClick={closeMenu}>
            <Image
              src="/imagens/Marca_horizontal.png"
              alt="Logo AGIN"
              width={120}
              height={48}
              className="h-10 w-auto"
              style={{ width: 'auto', height: 'auto' }}
              priority
            />
          </Link>
        </div>

        {/* Desktop */}
        <nav className="hidden md:flex items-center gap-8 text-white font-medium text-sm">


          {isLoggedIn ? (
            <Link href="/gestao" className="flex items-center gap-3 hover:opacity-80 transition-opacity">
              <div className="flex flex-col text-right">
                <span className="text-[10px] text-purple-300/80 uppercase tracking-widest leading-none">Bem-vindo(a)</span>
                <span className="text-sm font-bold text-white leading-tight capitalize">
                  {userName || "Usuário"}
                </span>
              </div>
              <div className="w-9 h-9 rounded-full bg-white/5 border border-white/20 ring-2 ring-orange-400/30 flex items-center justify-center text-white font-bold uppercase">
                {userName ? userName.charAt(0) : <User size={18} />}
              </div>
            </Link>
          ) : !isTelaLogin && (
            <Link href="/login" className="group inline-flex items-center gap-2 px-5 py-2 rounded-full border border-white/15 bg-white/5 hover:bg-orange-500 hover:border-orange-500 transition-all font-semibold">
              <span className="w-1.5 h-1.5 rounded-full bg-orange-400 group-hover:bg-white transition-colors" />
              Acessar Plataforma
            </Link>
          )}
        </nav>

        {/* Botão hambúrguer (mobile) — oculto quando o menu ficaria vazio (deslogado na tela de login) */}
        {(isLoggedIn || !isTelaLogin) && (
        <button
          onClick={toggleMenu}
          className="md:hidden inline-flex items-center justify-center p-2 rounded-lg text-white border border-white/10 bg-white/5 focus:outline-none focus-visible:ring-2 focus-visible:ring-orange-400"
        >
          {isMobileMenuOpen ? (
            <svg className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          ) : (
            <svg className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M4 6h16M4 12h16M4 18h16" />
            </svg>
          )}
        </button>
        )}
      </div>

      {/* Menu mobile — apenas lógica de autenticação */}
      {isMobileMenuOpen && (
        <div className="md:hidden bg-purple-950/95 backdrop-blur-xl text-white w-full absolute top-full left-0 z-40 border-b border-white/10">
          <div className="px-4 pt-2 pb-4">
            {isLoggedIn ? (
              <Link href="/gestao" onClick={closeMenu} className="flex items-center gap-3 px-3 py-3 rounded-xl border border-white/10 hover:bg-white/5">
                <div className="w-8 h-8 rounded-full bg-white/5 border border-white/20 flex items-center justify-center text-white font-bold uppercase">
                  {userName ? userName.charAt(0) : <User size={14} />}
                </div>
                <span className="text-sm font-bold text-white capitalize">Meu Painel ({userName})</span>
              </Link>
            ) : !isTelaLogin && (
              <Link href="/login" onClick={closeMenu} className="block px-3 py-3 rounded-xl bg-orange-500 hover:bg-orange-600 text-sm font-semibold text-center transition-colors">
                Acessar Plataforma
              </Link>
            )}
          </div>
        </div>
      )}
    </header>
  );
}
