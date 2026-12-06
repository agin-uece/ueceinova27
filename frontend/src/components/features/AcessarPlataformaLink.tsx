'use client';

import Link from 'next/link';
import { useRouter } from 'next/navigation';
import { getToken, isTokenExpired } from '@/lib/auth';

interface AcessarPlataformaLinkProps {
  className?: string;
  children: React.ReactNode;
}

// Leva direto ao painel quando já há sessão válida; senão, para o login
export function AcessarPlataformaLink({ className, children }: AcessarPlataformaLinkProps) {
  const router = useRouter();

  const handleClick = (e: React.MouseEvent<HTMLAnchorElement>) => {
    const token = getToken();
    if (token && !isTokenExpired(token)) {
      e.preventDefault();
      router.push('/gestao');
    }
  };

  return (
    <Link href="/login" onClick={handleClick} className={className}>
      {children}
    </Link>
  );
}
