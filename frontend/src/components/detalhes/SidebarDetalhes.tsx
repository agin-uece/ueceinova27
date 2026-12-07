import Link from "next/link";
import {
    ArrowLeft, Mail, Phone, Globe, Download, AlignLeft, Link as LinkIcon,
    ShieldCheck, Calendar, Gamepad2, Rocket, Briefcase, Layers, User,
    Clock, MapPin, Wrench
} from "lucide-react";
import { InfoItem } from "../ui/SharedUI";
import { formatarPlataformas } from "../features/jogos/plataformas";

const temValor = (v: any) => v !== null && v !== undefined && v !== "" && v !== "null" && v !== "undefined";

// Cor do botão "Website / Portfólio" por artefato (tokens --modulo-* do globals.css).
// Jogos e pessoas mantêm o botão escuro neutro que já existia.
const COR_BOTAO_SITE: Record<string, string> = {
    startups: "bg-modulo-startups hover:brightness-90",
    jogos: "bg-gray-900 hover:bg-black",
    pessoas: "bg-gray-800 hover:bg-black",
    protecoes: "bg-modulo-protecoes hover:brightness-90",
    laboratorios: "bg-modulo-laboratorios hover:brightness-90",
    servicos: "bg-modulo-servicos hover:brightness-90",
};

// Botões de link da pessoa (Lattes e perfil profissional)
const COR_LINK_PESSOA = "bg-modulo-pessoas-bg text-modulo-pessoas border border-modulo-pessoas/20 hover:brightness-95";

interface SidebarProps {
    entidade: string;
    data: any;
    urlRetorno: string;
    nomeJogoVinculado?: string | null;
}

export const SidebarDetalhes = ({ entidade, data, urlRetorno, nomeJogoVinculado }: SidebarProps) => {
    const formatarHora = (valor?: string | null) => {
        if (!valor) return null;
        if (valor.includes("T")) {
            return valor.split("T")[1]?.substring(0, 5) ?? null;
        }
        return valor.substring(0, 5);
    };

    const getHorario = () => {
        const abertura = formatarHora(data.horarioAbertura);
        const fechamento = formatarHora(data.horarioFechamento);

        if (abertura && fechamento) {
            return `${abertura} às ${fechamento}`;
        }
        if (abertura) return `A partir das ${abertura}`;
        if (fechamento) return `Até às ${fechamento}`;
        return null;
    };

    const horario = getHorario();

    const temResumoGeral =
        (entidade === 'protecoes' && (temValor(data.natureza) || temValor(data.dataDeposito) || data.jogoId)) ||
        (entidade === 'startups' && (temValor(data.status) || temValor(data.area) || temValor(data.email) || temValor(data.telefone))) ||
        (entidade === 'jogos' && (temValor(data.genero) || temValor(formatarPlataformas(data.plataformas)) || temValor(data.dataLancamento) || temValor(data.faixaEtaria))) ||
        (entidade === 'laboratorios' && (temValor(data.coordenacao) || temValor(data.localizacao) || temValor(horario))) ||
        (entidade === 'servicos' && temValor(data.areaAtuacao));

    const temContatos = temValor(data.linkDownload) || temValor(data.lattesURL) || temValor(data.linkD) ||
        temValor(data.site) || temValor(data.email) || temValor(data.telefone) || temValor(data.contato) || temValor(data.instagram);

    return (
        <div className="w-full min-w-0 space-y-6">
            {entidade !== 'pessoas' && temResumoGeral && (
                <div className="bg-white p-5 sm:p-6 rounded-2xl border border-gray-200/80 space-y-2 min-w-0 overflow-hidden break-words [overflow-wrap:anywhere] [&_*]:min-w-0">
                    <h3 className="text-[11px] font-medium uppercase tracking-[0.18em] text-gray-500 mb-4">Resumo Geral</h3>

                    {entidade === 'protecoes' && (
                        <>
                            {temValor(data.natureza) && <InfoItem icon={ShieldCheck} label="Natureza" value={data.natureza?.replace(/_/g, ' ')} colorClass="text-modulo-protecoes" />}
                            {temValor(data.dataDeposito) && <InfoItem icon={Calendar} label="Data Depósito" value={new Date(data.dataDeposito).toLocaleDateString('pt-BR')} colorClass="text-modulo-protecoes" />}
                            {data.jogoId && <InfoItem icon={Gamepad2} label="Jogo Vinculado" value={nomeJogoVinculado || `#${data.jogoId}`} colorClass="text-modulo-protecoes" />}
                        </>
                    )}
                    {entidade === 'startups' && (
                        <>
                            {temValor(data.status) && <InfoItem icon={Rocket} label="Status Atual" value={data.status} colorClass="text-modulo-startups" />}
                            {temValor(data.area) && <InfoItem icon={Briefcase} label="Área de Atuação" value={data.area} colorClass="text-modulo-startups" />}
                            {temValor(data.email) && <InfoItem icon={Mail} label="E-mail" value={data.email} colorClass="text-modulo-startups" />}
                            {temValor(data.telefone) && <InfoItem icon={Phone} label="Telefone" value={data.telefone} colorClass="text-modulo-startups" />}
                        </>
                    )}
                    {entidade === 'jogos' && (
                        <>
                            {temValor(data.genero) && <InfoItem icon={Gamepad2} label="Gênero Principal" value={data.genero} colorClass="text-modulo-jogos" />}
                            {temValor(formatarPlataformas(data.plataformas)) && (
                                <InfoItem
                                    icon={Layers}
                                    label={data.plataformas.length > 1 ? "Plataformas Suportadas" : "Plataforma Suportada"}
                                    value={formatarPlataformas(data.plataformas)}
                                    colorClass="text-modulo-jogos"
                                />
                            )}
                            {temValor(data.dataLancamento) && <InfoItem icon={Calendar} label="Data Lançamento" value={data.dataLancamento} colorClass="text-modulo-jogos" />}
                            {temValor(data.faixaEtaria) && <InfoItem icon={User} label="Faixa Etária" value={data.faixaEtaria?.replace(/_/g, ' ')} colorClass="text-modulo-jogos" />}
                        </>
                    )}
                    {entidade === 'laboratorios' && (
                        <>
                            {temValor(data.coordenacao) && <InfoItem icon={User} label="Coordenador(a)" value={data.coordenacao} colorClass="text-modulo-laboratorios" />}
                            {temValor(data.localizacao) && <InfoItem icon={MapPin} label="Localização" value={data.localizacao} colorClass="text-modulo-laboratorios" />}
                            {temValor(horario) && <InfoItem icon={Clock} label="Funcionamento" value={horario} colorClass="text-modulo-laboratorios" />}
                        </>
                    )}
                    {entidade === 'servicos' && (
                        <>
                            {temValor(data.areaAtuacao) && <InfoItem icon={Wrench} label="Área de Atuação" value={data.areaAtuacao} colorClass="text-modulo-servicos" />}
                        </>
                    )}
                </div>
            )}

            {temContatos && (
                <div className="bg-white p-5 sm:p-6 rounded-2xl border border-gray-200/80 space-y-3 min-w-0 overflow-hidden break-words [overflow-wrap:anywhere] [&_*]:min-w-0">
                    <h3 className="text-[11px] font-medium uppercase tracking-[0.18em] text-gray-500 mb-4">Canais de Contato</h3>

                    {temValor(data.contato) && entidade !== 'servicos' && (
                        <InfoItem icon={User} label="Pessoa de Contato" value={data.contato} colorClass="text-gray-500" />
                    )}

                    {entidade === 'jogos' && temValor(data.linkDownload) && (
                        <a
                            href={data.linkDownload}
                            target="_blank"
                            rel="noopener noreferrer"
                            className="flex items-center justify-center gap-2 w-full px-4 py-4 bg-modulo-jogos text-white rounded-xl font-medium text-xs uppercase tracking-widest hover:brightness-90 transition-all shadow-lg shadow-modulo-jogos-bg text-center"
                        >
                            <Download size={18} className="shrink-0" />
                            <span>Baixar Projeto</span>
                        </a>
                    )}

                    {temValor(data.lattesURL) && (
                        <a
                            href={data.lattesURL}
                            target="_blank"
                            rel="noopener noreferrer"
                            className={`flex items-center justify-center gap-2 w-full px-4 py-3.5 rounded-xl font-bold text-sm transition-all text-center ${COR_LINK_PESSOA}`}
                        >
                            <AlignLeft size={18} className="shrink-0" />
                            <span>Currículo Lattes</span>
                        </a>
                    )}

                    {temValor(data.linkD) && (
                        <a
                            href={data.linkD}
                            target="_blank"
                            rel="noopener noreferrer"
                            className={`flex items-center justify-center gap-2 w-full px-4 py-3.5 rounded-xl font-bold text-sm transition-all text-center ${COR_LINK_PESSOA}`}
                        >
                            <LinkIcon size={18} className="shrink-0" />
                            <span>Perfil Profissional</span>
                        </a>
                    )}

                    {temValor(data.site) && (
                        <a
                            href={data.site}
                            target="_blank"
                            rel="noopener noreferrer"
                            className={`flex items-center justify-center gap-2 w-full px-4 py-3.5 text-white rounded-xl font-bold text-sm transition-all text-center ${COR_BOTAO_SITE[entidade] ?? COR_BOTAO_SITE.servicos}`}
                        >
                            <Globe size={18} className="shrink-0" />
                            <span>Website / Portfólio</span>
                        </a>
                    )}

                    {temValor(data.instagram) && (
                        <a
                            href={data.instagram}
                            target="_blank"
                            rel="noopener noreferrer"
                            className="flex items-center justify-center gap-2 w-full px-4 py-3.5 bg-pink-50 text-pink-700 rounded-xl font-bold text-sm border border-pink-100 hover:bg-pink-100 transition-all text-center"
                        >
                            <Globe size={18} className="shrink-0" />
                            <span>Instagram</span>
                        </a>
                    )}

                    {temValor(data.email) && !['startups', 'servicos'].includes(entidade) && (
                        <InfoItem icon={Mail} label="E-mail" value={data.email} colorClass="text-gray-500" />
                    )}

                    {temValor(data.telefone) && !['startups', 'servicos'].includes(entidade) && (
                        <InfoItem icon={Phone} label="Telefone" value={data.telefone} colorClass="text-gray-500" />
                    )}
                </div>
            )}

            <Link
                href={urlRetorno}
                className="flex items-center justify-center gap-2 w-full px-4 py-4 bg-white border border-gray-200 text-gray-500 rounded-xl font-medium text-[10px] uppercase tracking-[0.16em] hover:bg-white hover:text-gray-900 hover:border-gray-300 transition-all text-center"
            >
                <ArrowLeft size={16} className="shrink-0" />
                <span>Ver todas as {entidade}</span>
            </Link>
        </div>
    );
};