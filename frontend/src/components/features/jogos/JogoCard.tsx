import Link from "next/link";
import { Cpu, Layers, Edit, Trash2, CheckSquare } from "lucide-react";
import { Jogo } from "@/types";
import { formatarPlataformas } from "./plataformas";

interface JogoCardProps {
    jogo: Jogo;
    userRole: string;
    isViewingMyGames: boolean;
    adminStatusFilter: string;
    onDelete: (id: number) => void;
    onValidate: (id: number) => void;
}

export function JogoCard({ jogo, userRole, isViewingMyGames, adminStatusFilter, onDelete, onValidate }: JogoCardProps) {
    const defaultImage = "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRO1HxPlq-7dE9Qk7GSDm7CvcVHhtgaS1c5pw&s";

    return (
        <div className="bg-white rounded-2xl border border-gray-200/80 overflow-hidden hover:border-gray-300 hover:shadow-[0_24px_60px_-28px_rgba(88,28,135,0.35)] hover:-translate-y-1 transition-all duration-300 group flex flex-col p-6">
            <Link href={`/entidades?tipo=jogos&id=${jogo.id}`} className="flex flex-col flex-1">
                <div className="flex items-start gap-4 mb-4">
                    <div className="w-20 h-20 shrink-0 rounded-2xl overflow-hidden bg-gray-50 border border-gray-100">
                        <img
                            src={jogo.urlFoto || defaultImage}
                            alt={jogo.nome}
                            onError={(e) => { e.currentTarget.src = defaultImage; }}
                            className="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500"
                        />
                    </div>

                    <div className="flex-1">
                        <div className="flex flex-wrap gap-2 mb-2">
                            {jogo.tipoJogo && (
                                <span className="inline-block bg-modulo-jogos-bg text-modulo-jogos px-2 py-1 rounded-lg text-[9px] font-medium uppercase tracking-[0.14em]">
                                    {jogo.tipoJogo.replace(/_/g, ' ')}
                                </span>
                            )}
                            {jogo.faixaEtaria && (
                                <span className="inline-block bg-blue-50 text-blue-600 px-2 py-1 rounded-lg text-[9px] font-medium uppercase tracking-[0.14em]">
                                    {jogo.faixaEtaria.replace(/_/g, ' ')}
                                </span>
                            )}
                            {(isViewingMyGames || adminStatusFilter) && jogo.status && (
                                <span className={`inline-block px-2 py-1 rounded-lg text-[9px] font-medium uppercase tracking-[0.14em]
                                    ${jogo.status === "APROVADO" ? "bg-green-100 text-green-600" :
                                    jogo.status === "REJEITADO" ? "bg-red-100 text-red-600" :
                                        "bg-yellow-100 text-yellow-600"}`}
                                >
                                    {jogo.status}
                                </span>
                            )}
                        </div>
                        <h3 className="text-lg font-semibold tracking-tight text-gray-900 group-hover:text-modulo-jogos transition-colors line-clamp-2 leading-tight">
                            {jogo.nome}
                        </h3>
                    </div>
                </div>

                <div className="flex-1 flex flex-col">
                    <p className="text-xs text-gray-500 font-medium line-clamp-3 mb-4">
                        {jogo.descricao || "Nenhuma descrição disponível."}
                    </p>
                    <div className="mt-auto flex flex-wrap gap-2">
                        <div className="flex items-center gap-1.5 text-gray-500 bg-gray-50 px-3 py-2 rounded-xl border border-gray-100">
                            <Cpu size={14} className="text-modulo-jogos" />
                            <span className="text-[10px] font-medium uppercase line-clamp-1">{jogo.engine || "Custom"}</span>
                        </div>
                        {jogo.plataformas?.length > 0 && (
                            <div className="flex items-center gap-1.5 text-gray-500 bg-gray-50 px-3 py-2 rounded-xl border border-gray-100">
                                <Layers size={14} className="text-modulo-jogos" />
                                <span className="text-[10px] font-medium uppercase line-clamp-1">{formatarPlataformas(jogo.plataformas)}</span>
                            </div>
                        )}
                    </div>
                </div>
            </Link>

            {(userRole === "ADMIN" || isViewingMyGames) && (
                <div className="border-t border-gray-100 pt-4 mt-6 flex items-center justify-end gap-2">
                    {userRole === "ADMIN" && (jogo.status === "PENDENTE" || adminStatusFilter === "PENDENTE") && (
                        <button
                            title="Validar Projeto"
                            onClick={(e) => { e.preventDefault(); onValidate(jogo.id); }}
                            className="p-2.5 bg-green-50 text-green-600 rounded-xl hover:bg-green-600 hover:text-white transition-all shadow-sm"
                        >
                            <CheckSquare size={16} />
                        </button>
                    )}
                    <Link href={`/admin/jogos/editar?id=${jogo.id}`} className="p-2.5 bg-blue-50 text-blue-600 rounded-xl hover:bg-blue-600 hover:text-white transition-all shadow-sm">
                        <Edit size={16} />
                    </Link>
                    <button onClick={(e) => { e.preventDefault(); onDelete(jogo.id); }} className="p-2.5 bg-red-50 text-red-600 rounded-xl hover:bg-red-600 hover:text-white transition-all shadow-sm">
                        <Trash2 size={16} />
                    </button>
                </div>
            )}
        </div>
    );
}