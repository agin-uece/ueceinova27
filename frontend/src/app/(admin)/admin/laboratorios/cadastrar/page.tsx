"use client";

import { apiFetch } from "@/lib/api";

import { useState, useEffect } from "react";
import { useRouter } from "next/navigation";
import Link from "next/link";
import { ArrowLeft, Beaker, XCircle, CheckCircle2, AlertCircle, Clock, X } from "lucide-react";
import { LaboratorioForm } from "@/components/features/laboratorios/LaboratorioForm";
import { useSecureAction } from "@/hooks/useSecureAction";

export default function CadastrarLaboratorioPage() {
    const router = useRouter();
    const { execute, isProcessing: isLoading } = useSecureAction();

    // Estado para banner de erro no topo e modal de sucesso centralizado
    const [errorMessage, setErrorMessage] = useState<string | null>(null);
    const [showSuccessModal, setShowSuccessModal] = useState(false);
    const [isPendingApproval, setIsPendingApproval] = useState(false);
    const [countdown, setCountdown] = useState(5);

    const handleCreate = async (payload: any) => {
        setErrorMessage(null);

        const result = await execute(async (pin?: string) => {
            const token = localStorage.getItem("userToken");
            const headers = new Headers();
            headers.append("Content-Type", "application/json");
            if (token) headers.append("Authorization", `Bearer ${token}`);
            if (pin) headers.append("X-MFA-PIN", pin);

            return apiFetch(`${process.env.NEXT_PUBLIC_API_URL}/laboratorios`, {
                method: "POST",
                headers: headers,
                body: JSON.stringify(payload)
            });
        });

        if (result.success) {
            setIsPendingApproval(Boolean(result.isPendingApproval));
            setCountdown(5);
            setShowSuccessModal(true);
        } else if (result.error) {
            let mensagem = result.error;
            try {
                const erroJson = JSON.parse(result.error);
                mensagem = erroJson.erro || erroJson.message || result.error;
            } catch {}

            setErrorMessage(
                typeof mensagem === "string"
                    ? mensagem
                    : "Ocorreu um erro ao tentar cadastrar o laboratório. Verifique os dados e tente novamente."
            );
            window.scrollTo({ top: 0, behavior: "smooth" });
        }
    };

    // Controla a contagem regressiva de 5 segundos e o redirecionamento
    useEffect(() => {
        if (!showSuccessModal) return;

        if (countdown <= 0) {
            router.push("/laboratorios/pesquisar");
            return;
        }

        const timer = setTimeout(() => {
            setCountdown((prev) => prev - 1);
        }, 1000);

        return () => clearTimeout(timer);
    }, [showSuccessModal, countdown, router]);

    return (
        <main className="min-h-screen bg-[#F8FAFC] pb-16 relative">
            {/* MODAL DE SUCESSO / ANÁLISE (5 SEGUNDOS) */}
            {showSuccessModal && (
                <div className="fixed inset-0 z-50 flex items-center justify-center bg-slate-950/60 backdrop-blur-xs px-4">
                    <div className="bg-white rounded-[32px] max-w-md w-full p-8 sm:p-9 shadow-2xl border border-slate-100 text-center space-y-6 animate-in fade-in zoom-in-95 duration-200">
                        <div className={`w-16 h-16 rounded-2xl flex items-center justify-center mx-auto border ${
                            isPendingApproval
                                ? "bg-amber-50 text-amber-600 border-amber-200/70"
                                : "bg-emerald-50 text-emerald-600 border-emerald-200/70"
                        }`}>
                            {isPendingApproval ? <Clock size={34} /> : <CheckCircle2 size={34} />}
                        </div>

                        <div className="space-y-2">
                            <h2 className="text-xl font-black text-slate-900 tracking-tight">
                                {isPendingApproval ? "Enviado para Análise" : "Laboratório Cadastrado!"}
                            </h2>
                            <p className="text-sm text-slate-500 leading-relaxed">
                                {isPendingApproval
                                    ? "Seu cadastro foi enviado e ficará disponível na plataforma após a aprovação do administrador."
                                    : "O laboratório foi criado com sucesso e já está disponível na plataforma."}
                            </p>
                        </div>

                        <div className="bg-slate-50 rounded-2xl py-3 px-4 border border-slate-200/70">
                            <p className="text-xs font-bold text-slate-500 uppercase tracking-wider">
                                Redirecionando em{" "}
                                <span className={`text-sm font-black ${isPendingApproval ? "text-amber-600" : "text-emerald-600"}`}>
                                    {countdown}s
                                </span>...
                            </p>
                        </div>

                        <button
                            onClick={() => router.push("/laboratorios/pesquisar")}
                            className={`w-full py-3.5 text-white font-bold text-xs uppercase tracking-widest rounded-2xl shadow-lg transition-all cursor-pointer ${
                                isPendingApproval
                                    ? "bg-amber-600 hover:bg-amber-700 shadow-amber-500/20"
                                    : "bg-emerald-600 hover:bg-emerald-700 shadow-emerald-500/20"
                            }`}
                        >
                            Ir para listagem agora
                        </button>
                    </div>
                </div>
            )}

            {/* CABEÇALHO STICKY */}
            <header className="bg-white/90 backdrop-blur-md border-b border-slate-200/80 sticky top-0 z-30">
                <div className="max-w-6xl mx-auto px-4 sm:px-6 py-4 flex items-center justify-between gap-4">
                    <div className="flex items-center gap-3.5 min-w-0">
                        <Link
                            href="/gestao/conteudo"
                            className="p-2.5 bg-slate-50 hover:bg-slate-100 border border-slate-200/80 rounded-xl text-slate-500 hover:text-slate-900 transition-colors shrink-0"
                            title="Voltar para Módulos - Conteúdo"
                        >
                            <ArrowLeft size={18} />
                        </Link>
                        <div className="p-2.5 bg-blue-50 text-blue-600 border border-blue-100 rounded-xl shrink-0">
                            <Beaker size={22} />
                        </div>
                        <div className="min-w-0">
                            <h1 className="text-lg sm:text-xl font-black text-slate-900 tracking-tight truncate">
                                Cadastrar Laboratório
                            </h1>
                            <p className="text-xs text-slate-500 hidden sm:block">
                                Preencha os dados abaixo para registrar um novo laboratório na plataforma.
                            </p>
                        </div>
                    </div>
                </div>
            </header>

            {/* CONTEÚDO PRINCIPAL */}
            <div className="max-w-6xl mx-auto px-4 sm:px-6 mt-8 space-y-8">
                {/* Banner de Erro */}
                {errorMessage && (
                    <div
                        role="alert"
                        className="p-4 rounded-2xl flex items-start justify-between gap-3 border bg-red-50 border-red-200/80 text-red-800 animate-in fade-in"
                    >
                        <div className="flex items-start gap-3">
                            <AlertCircle size={20} className="text-red-500 shrink-0 mt-0.5" />
                            <span className="text-sm font-medium leading-relaxed">{errorMessage}</span>
                        </div>
                        <button
                            type="button"
                            onClick={() => setErrorMessage(null)}
                            className="p-1 text-red-400 hover:text-red-600 rounded-lg transition-colors shrink-0"
                            title="Fechar aviso"
                        >
                            <X size={16} />
                        </button>
                    </div>
                )}

                {/* Formulário */}
                <LaboratorioForm onSubmit={handleCreate} isLoading={isLoading} />

                {/* Rodapé com ação de cancelamento centralizada no eixo do contêiner */}
                <div className="pt-6 border-t border-slate-200/80 flex justify-center">
                    <Link
                        href="/gestao/conteudo"
                        className="inline-flex items-center justify-center gap-2 px-6 py-3 rounded-2xl bg-white border border-slate-200 text-slate-500 hover:text-red-600 hover:border-red-200 hover:bg-red-50/60 font-bold text-xs uppercase tracking-widest transition-all shadow-xs"
                    >
                        <XCircle size={16} className="shrink-0" />
                        Cancelar Operação
                    </Link>
                </div>
            </div>
        </main>
    );
}