// Helpers de sessão: leitura do token JWT, verificação de expiração e logout.
// O backend emite tokens com validade de 2 horas (claim "exp", em segundos desde epoch).

export const TOKEN_KEY = "userToken";
export const USER_DATA_KEY = "userData";
export type UserRole = "ADMIN" | "PROFESSOR";

export function getToken(): string | null {
    if (typeof window === "undefined") return null;
    return localStorage.getItem(TOKEN_KEY);
}

/** Retorna o "exp" do token em milissegundos, ou null se o token não tiver exp ou não puder ser lido. */
export function getTokenExpiration(token: string): number | null {
    try {
        const payload = token.split(".")[1];
        const base64 = payload.replace(/-/g, "+").replace(/_/g, "/");
        const json = JSON.parse(atob(base64));
        return typeof json.exp === "number" ? json.exp * 1000 : null;
    } catch {
        return null;
    }
}

/** Token malformado conta como expirado (o backend também o rejeitaria). */
export function isTokenExpired(token: string): boolean {
    if (token.split(".").length !== 3) return true;
    const exp = getTokenExpiration(token);
    return exp !== null && Date.now() >= exp;
}

export function clearSession() {
    localStorage.removeItem(TOKEN_KEY);
    localStorage.removeItem(USER_DATA_KEY);
}

let redirecionando = false;

/** Limpa a sessão e manda o usuário para o login avisando que a sessão expirou. */
export function encerrarSessaoExpirada() {
    clearSession();
    if (redirecionando || window.location.pathname === "/login") return;
    redirecionando = true;
    window.location.replace("/login?sessao=expirada");
}

export interface AuthSession {
    isAuthenticated: boolean;
    role: UserRole | null;
    email: string | null;
    isAdmin: boolean;
    isProfessor: boolean;
    isVisitor: boolean;
}

const VISITOR_SESSION: AuthSession = {
    isAuthenticated: false,
    role: null,
    email: null,
    isAdmin: false,
    isProfessor: false,
    isVisitor: true,
};

export function getAuthSession(): AuthSession {
    if (typeof window === "undefined") return VISITOR_SESSION;

    const token = localStorage.getItem("userToken");
    if (!token) return VISITOR_SESSION;

    try {
        const parts = token.split(".");
        if (parts.length < 2) return VISITOR_SESSION;

        const base64 = parts[1].replace(/-/g, "+").replace(/_/g, "/");
        const payload = JSON.parse(atob(base64));

        // Considera visitante se o token já expirou
        if (typeof payload.exp === "number" && payload.exp * 1000 < Date.now()) {
            return VISITOR_SESSION;
        }

        const role: UserRole | null =
            payload.role === "ADMIN" || payload.role === "PROFESSOR"
                ? payload.role
                : null;

        if (!role) return VISITOR_SESSION;

        return {
            isAuthenticated: true,
            role,
            email: typeof payload.sub === "string" ? payload.sub : null,
            isAdmin: role === "ADMIN",
            isProfessor: role === "PROFESSOR",
            isVisitor: false,
        };
    } catch {
        return VISITOR_SESSION;
    }
}

export function isAdminUser(): boolean {
    return getAuthSession().isAdmin;
}
