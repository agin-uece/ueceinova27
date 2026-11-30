"use client";

import { useEffect, useRef } from "react";

interface HoverCircleTitleProps {
  text: string;
  /** Classes de tipografia aplicadas igualmente ao título e à camada do círculo (sem padding/margem) */
  className?: string;
  /** Raio do círculo em px */
  radius?: number;
}

/**
 * Título com um círculo que segue o mouse. Dentro do círculo as cores se invertem
 * (fundo laranja, letras roxas): a camada de cima repete o mesmo texto e é
 * recortada por um clip-path circular na posição do cursor.
 */
export function HoverCircleTitle({ text, className = "", radius = 44 }: HoverCircleTitleProps) {
  const wrapperRef = useRef<HTMLDivElement>(null);
  const layerRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    const wrapper = wrapperRef.current;
    const layer = layerRef.current;
    if (!wrapper || !layer) return;

    const reduzirMovimento = window.matchMedia("(prefers-reduced-motion: reduce)").matches;
    // Fator de suavização: quanto menor, mais o círculo "atrasa" atrás do cursor
    const suavizacao = reduzirMovimento ? 1 : 0.18;

    const alvo = { x: 0, y: 0, r: 0 };
    const atual = { x: 0, y: 0, r: 0 };
    let frame = 0;

    const desenhar = () => {
      atual.x += (alvo.x - atual.x) * suavizacao;
      atual.y += (alvo.y - atual.y) * suavizacao;
      atual.r += (alvo.r - atual.r) * (reduzirMovimento ? 1 : 0.14);
      // A camada é maior que o título em `radius` px de cada lado, então desloca o centro
      layer.style.clipPath = `circle(${atual.r.toFixed(2)}px at ${(atual.x + radius).toFixed(1)}px ${(atual.y + radius).toFixed(1)}px)`;

      const parado =
        Math.abs(alvo.x - atual.x) < 0.1 &&
        Math.abs(alvo.y - atual.y) < 0.1 &&
        Math.abs(alvo.r - atual.r) < 0.1;
      frame = parado ? 0 : requestAnimationFrame(desenhar);
    };

    const animar = () => {
      if (!frame) frame = requestAnimationFrame(desenhar);
    };

    const posicao = (e: PointerEvent) => {
      const rect = wrapper.getBoundingClientRect();
      return { x: e.clientX - rect.left, y: e.clientY - rect.top };
    };

    const aoEntrar = (e: PointerEvent) => {
      if (e.pointerType === "touch") return;
      const { x, y } = posicao(e);
      // Começa no ponto de entrada, para o círculo "nascer" sob o cursor
      atual.x = alvo.x = x;
      atual.y = alvo.y = y;
      alvo.r = radius;
      animar();
    };

    const aoMover = (e: PointerEvent) => {
      if (e.pointerType === "touch") return;
      const { x, y } = posicao(e);
      alvo.x = x;
      alvo.y = y;
      animar();
    };

    const aoSair = () => {
      alvo.r = 0;
      animar();
    };

    wrapper.addEventListener("pointerenter", aoEntrar);
    wrapper.addEventListener("pointermove", aoMover);
    wrapper.addEventListener("pointerleave", aoSair);
    return () => {
      wrapper.removeEventListener("pointerenter", aoEntrar);
      wrapper.removeEventListener("pointermove", aoMover);
      wrapper.removeEventListener("pointerleave", aoSair);
      cancelAnimationFrame(frame);
    };
  }, [radius]);

  return (
    <div ref={wrapperRef} className="relative inline-block cursor-default select-none">
      <h1 className={className}>{text}</h1>
      {/* Camada com folga de `radius` px em volta, para o círculo não ser cortado nas bordas */}
      <div
        ref={layerRef}
        aria-hidden="true"
        className={`${className} pointer-events-none absolute bg-orange-500 text-purple-950`}
        style={{ inset: -radius, padding: radius, clipPath: "circle(0px at 0px 0px)" }}
      >
        {text}
      </div>
    </div>
  );
}
