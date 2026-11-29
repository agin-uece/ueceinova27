"use client";

import { useState } from "react";
import Link from "next/link";
import {
    ArrowLeft, MapPin, Mail, Phone, Globe,
    Clock, Send, Headset, CheckCircle2,
    MessageSquare, Loader2, AlertCircle, ExternalLink
} from "lucide-react";

function InstagramLogo({ className = "w-4 h-4" }: { className?: string }) {
    return (
        <svg
            viewBox="0 0 24 24"
            fill="none"
            stroke="currentColor"
            strokeWidth="2"
            strokeLinecap="round"
            strokeLinejoin="round"
            className={className}
            aria-hidden="true"
        >
            <rect width="20" height="20" x="2" y="2" rx="5" ry="5" />
            <path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z" />
            <line x1="17.5" x2="17.51" y1="6.5" y2="6.5" />
        </svg>
    );
}

export default function ContatoPage() {
    const [formData, setFormData] = useState({
        nome: "",
        email: "",
        assunto: "",
        mensagem: ""
    });
    const [isSubmitting, setIsSubmitting] = useState(false);
    const [sucesso, setSucesso] = useState(false);
    const [erro, setErro] = useState("");

    const handleInputChange = (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) => {
        const { name, value } = e.target;
        setFormData(prev => ({ ...prev, [name]: value }));
    };

    const handleSubmit = async (e: React.FormEvent) => {
        e.preventDefault();
        setIsSubmitting(true);
        setErro("");

        try {
            const response = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/contato`, {
                method: "POST",
                headers: {
                    "Content-Type": "application/json",
                },
                body: JSON.stringify(formData),
            });

            if (response.ok) {
                setSucesso(true);
                setFormData({ nome: "", email: "", assunto: "", mensagem: "" });
                setTimeout(() => setSucesso(false), 5000);
            } else {
                let errorMessage = "Ocorreu um erro ao enviar a mensagem. Verifique os campos e tente novamente.";
                try {
                    const errorData = await response.json();
                    if (errorData.erro) errorMessage = errorData.erro;
                } catch {
                    // Ignora se não vier um JSON de erro válido
                }
                setErro(errorMessage);
            }
        } catch (error) {
            console.error("Erro na requisição:", error);
            setErro("Não foi possível conectar ao servidor. Verifique sua conexão de internet.");
        } finally {
            setIsSubmitting(false);
        }
    };

    const inputClass =
        "w-full px-4 py-3.5 rounded-xl bg-slate-50 border border-slate-200 text-sm text-slate-900 placeholder:text-slate-400 outline-none focus:bg-white focus:border-purple-600 focus:ring-4 focus:ring-purple-600/10 transition-all";

    return (
        <main className="w-full max-w-5xl mx-auto pb-16 space-y-8">
            {/* BARRA SUPERIOR SIMPLES */}
            <div className="flex items-center justify-between">
                <Link
                    href="/gestao"
                    className="inline-flex items-center gap-2 text-sm font-semibold text-slate-500 hover:text-slate-900 transition-colors group"
                >
                    <span className="p-2 rounded-xl bg-white border border-slate-200 group-hover:border-slate-300 shadow-xs transition-colors">
                        <ArrowLeft size={16} />
                    </span>
                    Voltar ao Painel
                </Link>

                <span className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full bg-purple-50 text-purple-700 border border-purple-100 text-xs font-bold">
                    <Clock size={13} />
                    Seg a Sex • 09h às 17h
                </span>
            </div>

            {/* HERO CARD */}
            <section className="relative overflow-hidden rounded-3xl bg-gradient-to-br from-purple-900 via-purple-800 to-indigo-900 p-8 sm:p-10 text-white shadow-lg shadow-purple-900/10">
                <div className="absolute -top-24 -right-24 w-72 h-72 rounded-full bg-orange-400/20 blur-3xl pointer-events-none" />
                <div className="absolute -bottom-24 -left-16 w-64 h-64 rounded-full bg-indigo-400/20 blur-3xl pointer-events-none" />

                <div className="relative z-10 flex flex-col md:flex-row md:items-end justify-between gap-6">
                    <div className="space-y-3 max-w-2xl">
                        <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-white/10 backdrop-blur-xs border border-white/15 text-xs font-bold uppercase tracking-wider text-orange-300">
                            <Headset size={14} />
                            Contato e Suporte • AGIN UECE
                        </div>
                        <h1 className="text-3xl sm:text-4xl font-black tracking-tight">
                            Fale com a nossa equipe
                        </h1>
                        <p className="text-purple-100/90 text-sm sm:text-base leading-relaxed">
                            Tem alguma dúvida sobre o ecossistema Inova UECE, quer propor uma parceria ou precisa de suporte? Envie uma mensagem abaixo ou acesse nossos canais oficiais.
                        </p>
                    </div>

                    <div className="flex flex-wrap items-center gap-3 shrink-0">
                        <a
                            href="https://www.instagram.com/agin.uece/"
                            target="_blank"
                            rel="noopener noreferrer"
                            className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl bg-white/10 hover:bg-white/20 border border-white/15 text-white text-xs font-bold transition-all backdrop-blur-xs"
                        >
                            <InstagramLogo className="w-4 h-4 text-pink-300" />
                            @agin.uece
                        </a>
                        <a
                            href="https://www.uece.br/agin/"
                            target="_blank"
                            rel="noopener noreferrer"
                            className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl bg-white text-purple-900 hover:bg-purple-50 text-xs font-bold transition-all shadow-sm"
                        >
                            <Globe size={15} />
                            Site Oficial
                            <ExternalLink size={12} className="opacity-60" />
                        </a>
                    </div>
                </div>
            </section>

            {/* CARDS DE CANAIS DIRETOS (LARGURA CONFORTÁVEL) */}
            <section className="grid grid-cols-1 md:grid-cols-3 gap-4">
                <a
                    href="mailto:agin@uece.br"
                    className="bg-white p-5 rounded-2xl border border-slate-200/80 shadow-xs hover:shadow-md hover:border-purple-200 transition-all flex items-start gap-4 group"
                >
                    <div className="p-3 bg-blue-50 text-blue-600 rounded-xl shrink-0 group-hover:bg-blue-600 group-hover:text-white transition-colors">
                        <Mail size={20} />
                    </div>
                    <div className="min-w-0">
                        <p className="text-[11px] font-bold text-slate-400 uppercase tracking-wider">E-mail Oficial</p>
                        <p className="text-sm font-bold text-slate-900 group-hover:text-blue-600 transition-colors mt-1 break-all">
                            agin@uece.br
                        </p>
                        <p className="text-xs text-slate-500 mt-0.5">Resposta em até 1 dia útil</p>
                    </div>
                </a>

                <a
                    href="tel:+558531019978"
                    className="bg-white p-5 rounded-2xl border border-slate-200/80 shadow-xs hover:shadow-md hover:border-purple-200 transition-all flex items-start gap-4 group"
                >
                    <div className="p-3 bg-emerald-50 text-emerald-600 rounded-xl shrink-0 group-hover:bg-emerald-600 group-hover:text-white transition-colors">
                        <Phone size={20} />
                    </div>
                    <div className="min-w-0">
                        <p className="text-[11px] font-bold text-slate-400 uppercase tracking-wider">Telefone</p>
                        <p className="text-sm font-bold text-slate-900 group-hover:text-emerald-600 transition-colors mt-1 whitespace-nowrap">
                            (85) 3101-9978
                        </p>
                        <p className="text-xs text-slate-500 mt-0.5">Segunda a sexta, 09h às 17h</p>
                    </div>
                </a>

                <div className="bg-white p-5 rounded-2xl border border-slate-200/80 shadow-xs flex items-start gap-4">
                    <div className="p-3 bg-rose-50 text-rose-600 rounded-xl shrink-0">
                        <MapPin size={20} />
                    </div>
                    <div className="min-w-0">
                        <p className="text-[11px] font-bold text-slate-400 uppercase tracking-wider">Endereço</p>
                        <p className="text-sm font-bold text-slate-900 mt-1 leading-snug">
                            Av. Dr. Silas Munguba, 1700
                        </p>
                        <p className="text-xs text-slate-500 mt-0.5">
                            Campus do Itaperi • Fortaleza, CE
                        </p>
                    </div>
                </div>
            </section>

            {/* FORMULÁRIO EM LARGURA TOTAL */}
            <section className="bg-white rounded-3xl border border-slate-200/80 shadow-sm p-6 sm:p-10">
                <div className="flex items-center gap-3.5 pb-6 mb-8 border-b border-slate-100">
                    <div className="p-3 bg-purple-50 text-purple-700 rounded-2xl border border-purple-100">
                        <MessageSquare size={22} />
                    </div>
                    <div>
                        <h2 className="text-xl font-black text-slate-900">Envie uma Mensagem</h2>
                        <p className="text-sm text-slate-500">
                            Preencha os campos abaixo e nossa equipe retornará pelo seu e-mail.
                        </p>
                    </div>
                </div>

                {erro && (
                    <div className="mb-6 p-4 bg-red-50 border border-red-200 text-red-700 rounded-2xl text-sm font-medium flex items-start gap-3">
                        <AlertCircle size={18} className="shrink-0 mt-0.5 text-red-600" />
                        <span>{erro}</span>
                    </div>
                )}

                {sucesso ? (
                    <div className="bg-emerald-50/70 border border-emerald-200 rounded-2xl p-12 flex flex-col items-center text-center animate-in zoom-in-95 duration-300">
                        <div className="w-16 h-16 bg-emerald-100 text-emerald-600 rounded-2xl flex items-center justify-center mb-4">
                            <CheckCircle2 size={36} />
                        </div>
                        <h3 className="text-xl font-black text-slate-900 mb-2">Mensagem Enviada!</h3>
                        <p className="text-sm text-slate-600 max-w-md">
                            Agradecemos o seu contato. Nossa equipe retornará o mais breve possível.
                        </p>
                    </div>
                ) : (
                    <form onSubmit={handleSubmit} className="space-y-6">
                        <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div>
                                <label className="block text-xs font-bold text-slate-700 mb-2">
                                    Seu Nome <span className="text-red-500">*</span>
                                </label>
                                <input
                                    required
                                    type="text"
                                    name="nome"
                                    value={formData.nome}
                                    onChange={handleInputChange}
                                    className={inputClass}
                                    placeholder="Como devemos te chamar?"
                                />
                            </div>

                            <div>
                                <label className="block text-xs font-bold text-slate-700 mb-2">
                                    Seu E-mail <span className="text-red-500">*</span>
                                </label>
                                <input
                                    required
                                    type="email"
                                    name="email"
                                    value={formData.email}
                                    onChange={handleInputChange}
                                    className={inputClass}
                                    placeholder="exemplo@email.com"
                                />
                            </div>
                        </div>

                        <div>
                            <label className="block text-xs font-bold text-slate-700 mb-2">
                                Assunto <span className="text-red-500">*</span>
                            </label>
                            <input
                                required
                                type="text"
                                name="assunto"
                                value={formData.assunto}
                                onChange={handleInputChange}
                                className={inputClass}
                                placeholder="Qual o motivo do contato?"
                            />
                        </div>

                        <div>
                            <label className="block text-xs font-bold text-slate-700 mb-2">
                                Mensagem <span className="text-red-500">*</span>
                            </label>
                            <textarea
                                required
                                name="mensagem"
                                rows={5}
                                value={formData.mensagem}
                                onChange={handleInputChange}
                                className={`${inputClass} resize-y min-h-[140px]`}
                                placeholder="Escreva sua mensagem com detalhes aqui..."
                            />
                        </div>

                        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 pt-2">
                            <p className="text-xs text-slate-400">
                                Campos marcados com <span className="text-red-500 font-bold">*</span> são obrigatórios.
                            </p>
                            <button
                                type="submit"
                                disabled={isSubmitting}
                                className="w-full sm:w-auto px-8 py-3.5 bg-purple-700 hover:bg-purple-800 text-white font-bold rounded-xl shadow-lg shadow-purple-700/20 text-xs uppercase tracking-widest transition-all flex items-center justify-center gap-2 disabled:opacity-60 disabled:cursor-not-allowed cursor-pointer"
                            >
                                {isSubmitting ? (
                                    <>
                                        <Loader2 size={16} className="animate-spin" />
                                        Enviando...
                                    </>
                                ) : (
                                    <>
                                        <Send size={16} />
                                        Enviar Mensagem
                                    </>
                                )}
                            </button>
                        </div>
                    </form>
                )}
            </section>
        </main>
    );
}