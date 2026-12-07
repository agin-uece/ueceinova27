// Tipagem Genérica de Paginação do Spring Boot
export interface SpringPageResponse<T> {
    content: T[];
    totalElements: number;
    totalPages: number;
    number: number;
    size: number;
}

// Tipagem de Opção de Incubação
export interface Incubacao {
    id: number;
    nome: string;
}

// Tipagem Específica da Startup
export interface Startup {
    id?: number;
    nome: string;
    descricao: string;
    area: string;
    dataFundacao: string;
    site: string;
    email: string;
    telefone: string;
    logo: string;
    incubacao?: string;
    incubacaoId?: number;
    fotos: string[];
}

export interface Servico {
    id: number;
    nome: string;
    prestadoresNomes: string[];
    areaAtuacao: string;
    descricao: string;
    contato: string;
    email: string;
    telefone: string;
    urlFoto?: string | null;
}

export interface PessoaPrestador {
    id: number;
    nome: string;
}

export interface Protecao {
    id?: number;
    nome: string;
    resumo: string;
    instituicao: string;
    natureza: string;
    tipos: string[];
    dataDeposito: string;
    infoExtra: string;
    area: string;
    nivelMaturidade: string;
    aplicacao: string;
    status: string;
    titular: string;
    diferencialTecnologico: string;
    numeroProtocolo: string;
    jogoId: string | number | null;
    inventores?: string[];
    codId?: string;
}

export interface Pessoa {
    id?: number;
    nome: string;
    email: string;
    telefone: string;
    areaPesquisa: string;
    titulacao: string;
    instituicao: string;
    papel: string;
    site: string;
    lattesURL: string;
    linkD: string;
    curso: string;
    descricao: string;
    anoFormacao: string;
    urlFoto: string;
    matricula: string;
    laboratorioId?: number | string;
    startupIds?: number[];
    protecaoIds?: number[];
}

// Interface genérica útil para os autocompletes
export interface EntidadeBasica {
    id: number;
    nome: string;
}

export interface Laboratorio {
    id: number;
    nome: string;
    descricao: string;
    coordenacao: string;
    area: string;
    curso?: string;
    centro?: string;
    urlFoto: string | null;
    naturezas: string[];
    status?: string;
}

export interface Jogo {
    id: number;
    nome: string;
    descricao: string;
    genero: string;
    tipoJogo?: string;
    faixaEtaria?: string;
    plataformas: string[];
    urlFoto: string | null;
    engine: string | null;
    linguagens?: string[];
    status?: string;
}

// Interfaces para os auxiliares (Engines e Linguagens)
export interface Engine {
    id: number;
    nome: string;
}

export interface Linguagem {
    id: number;
    nome: string;
}

export interface JogoFormData {
    nome: string;
    descricao: string;
    genero: string;
    plataformas: string[];
    dataLancamento: string;
    linkDownload: string;
    site: string;
    engine: string;
    linguagens: string[];
    tipoJogo: string;
    anoDesenvolvimento: string;
    estagioDesenvolvimento: string;
    urlFoto: string;
    faixaEtaria?: string;
}

