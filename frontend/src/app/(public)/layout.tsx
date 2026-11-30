import { Header } from '@/components/layout/Header';
import { Footer } from '@/components/layout/Footer';
import { BackgroundDecor } from '@/components/layout/BackgroundDecor';

export default function PublicLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <div className="bg-slate-50 pt-16 flex flex-col min-h-screen w-full">
      <Header />
      <BackgroundDecor />
      
      <main className="relative z-10 flex-grow">
        {children}
      </main>
      
      <Footer />
    </div>
  );
}