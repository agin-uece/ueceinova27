import { useCallback, useState } from "react";

// Indica se o estado atual do formulário difere do estado inicial (ex.: dados carregados para edição).
// Usado para só habilitar "Salvar alterações" quando o usuário realmente mudou algo.
export function useHouveAlteracao<T>(atual: T) {
    const [base, setBase] = useState(() => JSON.stringify(atual));

    // Troca a base de comparação: quando os dados chegam da API ou o próprio formulário
    // ajusta os dados iniciais (isso não é alteração do usuário). Aceita valor ou função.
    const redefinirBase = useCallback((novaBase: T | ((baseAtual: T) => T)) => {
        setBase(prev =>
            JSON.stringify(
                typeof novaBase === "function"
                    ? (novaBase as (baseAtual: T) => T)(JSON.parse(prev))
                    : novaBase
            )
        );
    }, []);

    return { houveAlteracao: JSON.stringify(atual) !== base, redefinirBase };
}
