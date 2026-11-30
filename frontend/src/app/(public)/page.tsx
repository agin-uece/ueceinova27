import { AboutSection } from '@/components/features/AboutSection';
import { ExploreSection } from '@/components/features/ExploreSection';

export default function Home() {
  return (
    <div className="w-full">
      <ExploreSection />
      <AboutSection />
    </div>
  );
}
