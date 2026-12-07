// value = constante do enum Plataforma no backend; label = texto exibido
export const PLATAFORMA_OPCOES = [
    { value: "PC", label: "PC" },
    { value: "MOBILE", label: "Mobile" },
    { value: "CONSOLE", label: "Console" },
    { value: "WEB", label: "Web" },
    { value: "JOGO_FISICO", label: "Jogo Físico" },
];

const ORDEM = PLATAFORMA_OPCOES.map(op => op.value);
const LABELS = Object.fromEntries(PLATAFORMA_OPCOES.map(op => [op.value, op.label]));

export function labelPlataforma(valor: string): string {
    return LABELS[valor] ?? valor.replace(/_/g, " ");
}

// O backend devolve um Set (sem ordem garantida): ordena pela ordem das opções,
// deixando valores desconhecidos no fim
export function ordenarPlataformas(valores: unknown): string[] {
    if (!Array.isArray(valores)) return [];
    const posicao = (v: string) => (ORDEM.indexOf(v) === -1 ? ORDEM.length : ORDEM.indexOf(v));
    return [...new Set(valores.filter((v): v is string => typeof v === "string"))]
        .sort((a, b) => posicao(a) - posicao(b));
}

// Ex.: ["MOBILE", "PC"] -> "PC, Mobile"
export function formatarPlataformas(valores: unknown): string {
    return ordenarPlataformas(valores).map(labelPlataforma).join(", ");
}
