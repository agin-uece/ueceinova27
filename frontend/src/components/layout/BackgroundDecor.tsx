/**
 * Fundo decorativo das páginas claras: linhas finas em roxo, com opacidade
 * muito baixa, só para tirar a sensação de "branco vazio".
 * Fica fixo atrás do conteúdo e não recebe cliques.
 */
export function BackgroundDecor() {
  return (
    <div aria-hidden="true" className="pointer-events-none fixed inset-0 z-0 overflow-hidden text-purple-700">

      {/* Pontilhado suave, esmaecendo para as bordas */}
      <div
        className="absolute inset-0 opacity-[0.07]"
        style={{
          backgroundImage: "radial-gradient(currentColor 1px, transparent 1px)",
          backgroundSize: "28px 28px",
          maskImage: "radial-gradient(ellipse 70% 60% at 50% 40%, black 10%, transparent 75%)",
          WebkitMaskImage: "radial-gradient(ellipse 70% 60% at 50% 40%, black 10%, transparent 75%)",
        }}
      />

      {/* Órbitas no canto superior direito */}
      <svg
        className="absolute -top-64 -right-64 w-[900px] h-[900px] opacity-[0.09]"
        viewBox="0 0 900 900"
        fill="none"
        stroke="currentColor"
      >
        <circle cx="450" cy="450" r="200" strokeWidth="1" />
        <circle cx="450" cy="450" r="290" strokeWidth="1" />
        <circle cx="450" cy="450" r="380" strokeWidth="0.75" />
        <g className="animate-orbit" style={{ transformOrigin: "450px 450px" }}>
          <circle cx="450" cy="450" r="335" strokeWidth="1" strokeDasharray="2 10" />
          <circle cx="785" cy="450" r="4" fill="currentColor" stroke="none" />
        </g>
      </svg>

      {/* Arcos no canto inferior esquerdo */}
      <svg
        className="absolute -bottom-72 -left-72 w-[800px] h-[800px] opacity-[0.08]"
        viewBox="0 0 800 800"
        fill="none"
        stroke="currentColor"
      >
        <circle cx="400" cy="400" r="240" strokeWidth="1" />
        <circle cx="400" cy="400" r="320" strokeWidth="0.75" strokeDasharray="1 7" />
        <circle cx="400" cy="400" r="390" strokeWidth="0.75" />
      </svg>

      {/* Linhas diagonais e marcadores "+" espalhados */}
      <svg className="absolute inset-0 w-full h-full opacity-[0.08]" fill="none" stroke="currentColor">
        <line x1="-5%" y1="78%" x2="45%" y2="108%" strokeWidth="1" />
        <line x1="62%" y1="-5%" x2="105%" y2="22%" strokeWidth="1" />
      </svg>
      <span className="absolute left-[18%] top-[22%] text-[18px] leading-none opacity-[0.12] -translate-x-1/2 -translate-y-1/2">+</span>
      <span className="absolute right-[12%] top-[58%] text-[18px] leading-none opacity-[0.12]">+</span>
      <span className="absolute left-[42%] bottom-[12%] text-[14px] leading-none opacity-[0.10]">+</span>
    </div>
  );
}
