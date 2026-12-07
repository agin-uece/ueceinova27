export const MAX_TELEFONE_CHARS = 15; 

export function formatarTelefone(valor: string): string {
    const digitos = valor.replace(/\D/g, "").slice(0, 11);
    if (digitos.length === 0) return "";
    if (digitos.length <= 2) return `(${digitos}`;
    if (digitos.length <= 6) return `(${digitos.slice(0, 2)}) ${digitos.slice(2)}`;
    if (digitos.length <= 10) return `(${digitos.slice(0, 2)}) ${digitos.slice(2, 6)}-${digitos.slice(6)}`;
    return `(${digitos.slice(0, 2)}) ${digitos.slice(2, 7)}-${digitos.slice(7)}`;
}

export function validarTelefone(valor: string): string | undefined {
    const digitos = valor.replace(/\D/g, "");
    if (digitos.length === 0) return undefined; 
    if (digitos.length < 10 || digitos.length > 11) {
        return "Informe um telefone válido com DDD (10 ou 11 dígitos).";
    }
    if (digitos[0] === "0" || digitos[1] === "0") {
        return "Informe um DDD válido.";
    }
    if (digitos.length === 11 && digitos[2] !== "9") {
        return "Números de celular (11 dígitos) devem começar com 9 após o DDD.";
    }
    return undefined;
}