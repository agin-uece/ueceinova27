"use client";

import { useState, useEffect } from "react";
import {
    Save, Info, Globe, Mail, Phone, AtSign,
    Image as ImageIcon, Check, Layers, Loader2, AlertCircle
} from "lucide-react";
import { FormGroup } from "@/components/ui/FormGroup";
import { useHouveAlteracao } from "@/hooks/useHouveAlteracao";
import { Incubacao } from "@/types/entidades";
import { formatarTelefone, validarTelefone, MAX_TELEFONE_CHARS } from "@/lib/telefone";

interface StartupFormProps {
    initialData?: any;
    // Pode devolver se salvou (edição), para zerar o controle de alterações
    onSubmit: (payload: any) => void | Promise<boolean | void>;
    isLoading: boolean;
}

const formatarCNPJ = (valor: string) => {
    const apenasNumeros = valor.replace(/\D/g, "").slice(0, 14);
    return apenasNumeros
        .replace(/^(\d{2})(\d)/, "$1.$2")
        .replace(/^(\d{2})\.(\d{3})(\d)/, "$1.$2.$3")
        .replace(/\.(\d{3})(\d)/, ".$1/$2")
        .replace(/(\d{4})(\d)/, "$1-$2");
};

const validarCNPJ = (cnpj: string) => {
    const numeros = cnpj.replace(/\D/g, "");
    if (numeros.length !== 14) return false;
    if (/^(\d)\1+$/.test(numeros)) return false;

    let tamanho = numeros.length - 2;
    let base = numeros.substring(0, tamanho);
    const digitos = numeros.substring(tamanho);
    let soma = 0;
    let pos = tamanho - 7;

    for (let i = tamanho; i >= 1; i--) {
        soma += Number(base.charAt(tamanho - i)) * pos--;
        if (pos < 2) pos = 9;
    }
    let resultado = soma % 11 < 2 ? 0 : 11 - (soma % 11);
    if (resultado !== Number(digitos.charAt(0))) return false;

    tamanho = tamanho + 1;
    base = numeros.substring(0, tamanho);
    soma = 0;
    pos = tamanho - 7;
    for (let i = tamanho; i >= 1; i--) {
        soma += Number(base.charAt(tamanho - i)) * pos--;
        if (pos < 2) pos = 9;
    }
    resultado = soma % 11 < 2 ? 0 : 11 - (soma % 11);
    return resultado === Number(digitos.charAt(1));
};

const obterDataHojeLocal = () => {
    const hoje = new Date();
    const ano = hoje.getFullYear();
    const mes = String(hoje.getMonth() + 1).padStart(2, "0");
    const dia = String(hoje.getDate()).padStart(2, "0");
    return `${ano}-${mes}-${dia}`;
};

export function StartupForm({ initialData, onSubmit, isLoading }: StartupFormProps) {
    const [incubacoes, setIncubacoes] = useState<Incubacao[]>([]);
    const [loadingIncubacoes, setLoadingIncubacoes] = useState(true);

    const [formData, setFormData] = useState({
        nome: initialData?.nome || "",
        descricao: initialData?.descricao || "",
        area: initialData?.area || "",
        dataFundacao: initialData?.dataFundacao || "",
        site: initialData?.site || "",
        email: initialData?.email || "",
        telefone: initialData?.telefone ? formatarTelefone(initialData.telefone) : "",
        logo: initialData?.logo || "",
        incubacaoId: (initialData?.incubacaoId ?? null) as number | null,
        fotosInput: initialData?.fotos ? initialData.fotos.join(", ") : "",
        cnpj: initialData?.cnpj ? formatarCNPJ(initialData.cnpj) : "",
        instagram: initialData?.instagram || "",
        pessoasIds: initialData?.pessoasIds || ([] as number[])
    });

    const { houveAlteracao, redefinirBase } = useHouveAlteracao(formData);
    const semAlteracoes = Boolean(initialData) && !houveAlteracao;

    const [cnpjErro, setCnpjErro] = useState<string | null>(null);
    const [dataErro, setDataErro] = useState<string | null>(null);
    const [incubacaoErro, setIncubacaoErro] = useState<string | null>(null);

    const dataHoje = obterDataHojeLocal();

    useEffect(() => {
        const carregarIncubacoes = async () => {
            try {
                const res = await fetch(`${process.env.NEXT_PUBLIC_API_URL}/incubacoes`);
                if (res.ok) {
                    const data: Incubacao[] = await res.json();
                    setIncubacoes(Array.isArray(data) ? data : []);
                }
            } catch (error) {
                console.error("Erro ao carregar opções de incubação:", error);
            } finally {
                setLoadingIncubacoes(false);
            }
        };

        carregarIncubacoes();
    }, []);

    const handleChange = (e: React.ChangeEvent<HTMLInputElement | HTMLSelectElement | HTMLTextAreaElement>) => {
        const { name, value } = e.target;

        if (name === "cnpj") {
            const formatado = formatarCNPJ(value);
            setFormData(prev => ({ ...prev, cnpj: formatado }));
            if (cnpjErro) setCnpjErro(null);
            return;
        }

        if (name === "telefone") {
            setFormData(prev => ({ ...prev, telefone: formatarTelefone(value) }));
            return;
        }

        if (name === "dataFundacao") {
            setFormData(prev => ({ ...prev, dataFundacao: value }));
            if (value && value > obterDataHojeLocal()) {
                setDataErro("A data de fundação não pode ser posterior à data atual.");
            } else {
                setDataErro(null);
            }
            return;
        }

        setFormData(prev => ({ ...prev, [name]: value }));
    };

    const handleCnpjBlur = () => {
        if (!formData.cnpj) {
            setCnpjErro("O CNPJ é obrigatório.");
            return;
        }
        if (!validarCNPJ(formData.cnpj)) {
            setCnpjErro("CNPJ inválido. Verifique os números digitados.");
        } else {
            setCnpjErro(null);
        }
    };

    const erroTelefone = validarTelefone(formData.telefone);
    const handleSubmit = async (e: React.FormEvent) => {
        e.preventDefault();

        let temErro = false;

        if (!validarCNPJ(formData.cnpj)) {
            setCnpjErro("Informe um CNPJ válido antes de salvar.");
            temErro = true;
        }

        if (erroTelefone) {
            temErro = true;
        }

        if (formData.dataFundacao && formData.dataFundacao > obterDataHojeLocal()) {
            setDataErro("A data de fundação não pode ser posterior à data atual.");
            temErro = true;
        }

        if (formData.incubacaoId === null) {
            setIncubacaoErro("Selecione uma opção de incubação.");
            temErro = true;
        }

        if (temErro) return;

        const fotosArray = formData.fotosInput
            .split(",")
            .map((f: string) => f.trim())
            .filter((f: string) => f !== "");

        const payload = {
            ...formData,
            cnpj: formData.cnpj.replace(/\D/g, ""),
            fotos: fotosArray,
            dataFundacao: formData.dataFundacao || null,
            incubacaoId: formData.incubacaoId,
        };

        const salvou = await onSubmit(payload);
        if (salvou) redefinirBase(formData);
    };

    return (
        <form onSubmit={handleSubmit} className="grid grid-cols-1 lg:grid-cols-3 gap-8">
            <div className="lg:col-span-2 space-y-6">

                {/* IDENTIDADE DO NEGÓCIO */}
                <section className="bg-white p-8 rounded-[32px] shadow-sm border border-slate-200 space-y-6">
                    <div className="flex items-center gap-2 border-b border-slate-100 pb-4">
                        <Info size={18} className="text-red-500" />
                        <h2 className="font-black uppercase text-xs tracking-widest text-slate-800">Identidade do Negócio</h2>
                    </div>

                    <div className="space-y-4">
                        <FormGroup label="Nome da Startup/Empresa *">
                            <input
                                type="text" name="nome" required value={formData.nome} onChange={handleChange}
                                className="w-full px-4 py-3 rounded-xl border border-slate-200 bg-slate-50 focus:bg-white focus:ring-2 focus:ring-red-500 outline-none transition-all text-sm font-medium"
                                placeholder="Ex: InovaTech Solutions"
                            />
                        </FormGroup>

                        <FormGroup label="CNPJ *">
                            <input
                                type="text"
                                name="cnpj"
                                inputMode="numeric"
                                maxLength={18}
                                required
                                value={formData.cnpj}
                                onChange={handleChange}
                                onBlur={handleCnpjBlur}
                                className={`w-full px-4 py-3 rounded-xl border bg-slate-50 focus:bg-white focus:ring-2 outline-none transition-all text-sm font-medium ${
                                    cnpjErro
                                        ? "border-red-400 focus:ring-red-500 text-red-900"
                                        : "border-slate-200 focus:ring-red-500"
                                }`}
                                placeholder="00.000.000/0000-00"
                            />
                            {cnpjErro && (
                                <p className="mt-1.5 text-xs font-semibold text-red-600 flex items-center gap-1.5">
                                    <AlertCircle size={14} /> {cnpjErro}
                                </p>
                            )}
                        </FormGroup>

                        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                            <FormGroup label="Área de Atuação">
                                <input type="text" name="area" value={formData.area} onChange={handleChange} className="w-full px-4 py-3 rounded-xl border border-slate-200 bg-slate-50 outline-none text-sm" placeholder="Ex: EdTech, Fintech..." />
                            </FormGroup>
                            <FormGroup label="Data de Fundação">
                                <input
                                    type="date"
                                    name="dataFundacao"
                                    max={dataHoje}
                                    value={formData.dataFundacao}
                                    onChange={handleChange}
                                    className={`w-full px-4 py-3 rounded-xl border bg-slate-50 outline-none text-sm transition-all ${
                                        dataErro
                                            ? "border-red-400 focus:ring-2 focus:ring-red-500 text-red-900"
                                            : "border-slate-200 focus:ring-2 focus:ring-red-500"
                                    }`}
                                />
                                {dataErro && (
                                    <p className="mt-1.5 text-xs font-semibold text-red-600 flex items-center gap-1.5">
                                        <AlertCircle size={14} /> {dataErro}
                                    </p>
                                )}
                            </FormGroup>
                        </div>

                        <FormGroup label="Descrição / Pitch">
                            <textarea
                                name="descricao" rows={4} maxLength={255} value={formData.descricao} onChange={handleChange}
                                className="w-full px-4 py-3 rounded-xl border border-slate-200 bg-slate-50 focus:bg-white focus:ring-2 focus:ring-red-500 outline-none transition-all resize-none text-sm"
                                placeholder="Breve descrição do modelo de negócio..."
                            />
                            <p className="text-right text-[10px] font-bold text-gray-400 mt-1">{formData.descricao.length}/255</p>
                        </FormGroup>
                    </div>
                </section>

                {/* VÍNCULO */}
                <section className="bg-white p-8 rounded-[32px] shadow-sm border border-slate-200 space-y-6">
                    <div className="flex items-center gap-2 border-b border-slate-100 pb-4">
                        <Layers size={18} className="text-red-500" />
                        <h2 className="font-black uppercase text-xs tracking-widest text-slate-800">Vínculo com o Ecossistema</h2>
                    </div>
                    <div>
                        <label className="block text-[10px] font-black text-slate-400 uppercase tracking-widest mb-3 ml-1">
                            Incubação *
                        </label>
                        {loadingIncubacoes ? (
                            <div className="flex items-center gap-2 text-xs text-slate-400 py-2">
                                <Loader2 size={15} className="animate-spin" /> Carregando opções...
                            </div>
                        ) : incubacoes.length > 0 ? (
                            <div className="flex flex-wrap gap-3">
                                {incubacoes.map((inc) => {
                                    const selected = formData.incubacaoId === inc.id;
                                    return (
                                        <button
                                            key={inc.id}
                                            type="button"
                                            onClick={() => {
                                                setFormData(p => ({ ...p, incubacaoId: inc.id }));
                                                if (incubacaoErro) setIncubacaoErro(null);
                                            }}
                                            className={`px-6 py-2.5 rounded-full text-[10px] font-black transition-all border flex items-center gap-2 uppercase tracking-tighter ${
                                                selected
                                                    ? "bg-red-600 border-red-600 text-white shadow-md shadow-red-100"
                                                    : "bg-white border-slate-200 text-slate-400 hover:border-red-400"
                                            }`}
                                        >
                                            {selected && <Check size={14} />} {inc.nome}
                                        </button>
                                    );
                                })}
                            </div>
                        ) : (
                            <p className="text-xs text-slate-400 italic">Nenhuma opção de incubação disponível.</p>
                        )}
                        {incubacaoErro && (
                            <p className="mt-2 text-xs font-semibold text-red-600 flex items-center gap-1.5">
                                <AlertCircle size={14} /> {incubacaoErro}
                            </p>
                        )}
                    </div>
                </section>
            </div>

            {/* COLUNA LATERAL */}
            <div className="space-y-6">
                <section className="bg-white p-6 rounded-[32px] shadow-sm border border-slate-200 space-y-4">
                    <div className="flex items-center gap-2 border-b border-slate-100 pb-3">
                        <ImageIcon size={18} className="text-red-500" />
                        <h2 className="font-black uppercase text-[10px] tracking-widest text-slate-800">Mídia Visual</h2>
                    </div>
                    <div className="space-y-4">
                        <FormGroup label="URL do Logo">
                            <input type="text" name="logo" value={formData.logo} onChange={handleChange} className="w-full px-4 py-2.5 text-xs border-b border-slate-100 outline-none bg-transparent" placeholder="https://..." />
                        </FormGroup>
                        <FormGroup label="Outras Fotos (URLs separadas por vírgula)">
                            <textarea name="fotosInput" rows={3} value={formData.fotosInput} onChange={handleChange} className="w-full px-3 py-2 text-xs border border-slate-100 rounded-xl bg-slate-50 outline-none resize-none" placeholder="url1, url2..." />
                        </FormGroup>
                    </div>
                </section>

                <section className="bg-white p-6 rounded-[32px] shadow-sm border border-slate-200 space-y-4">
                    <div className="flex items-center gap-2 border-b border-slate-100 pb-3">
                        <Globe size={18} className="text-red-500" />
                        <h2 className="font-black uppercase text-[10px] tracking-widest text-slate-800">Canais Digitais</h2>
                    </div>
                    <div className="space-y-3">
                        <div className="flex items-center gap-2 p-3 bg-slate-50 rounded-xl border border-slate-100">
                            <Mail size={16} className="text-slate-400" />
                            <input type="email" name="email" value={formData.email} onChange={handleChange} className="bg-transparent outline-none text-xs w-full font-medium" placeholder="E-mail comercial" />
                        </div>
                        <div className="space-y-1">
                            <div className={`flex items-center gap-2 p-3 rounded-xl border transition-colors ${
                                erroTelefone ? "bg-red-50 border-red-400" : "bg-slate-50 border-slate-100"
                            }`}>
                                <Phone size={16} className={erroTelefone ? "text-red-400 shrink-0" : "text-slate-400 shrink-0"} />
                                <input
                                    type="tel"
                                    inputMode="numeric"
                                    name="telefone"
                                    maxLength={MAX_TELEFONE_CHARS}
                                    aria-invalid={Boolean(erroTelefone)}
                                    value={formData.telefone}
                                    onChange={handleChange}
                                    className="bg-transparent outline-none text-xs w-full font-medium"
                                    placeholder="(85) 99999-9999"
                                />
                            </div>
                            {erroTelefone && (
                                <p className="text-[11px] text-red-500 font-medium ml-1">{erroTelefone}</p>
                            )}
                        </div>
                        <div className="flex items-center gap-2 p-3 bg-slate-50 rounded-xl border border-slate-100">
                            <AtSign size={16} className="text-slate-400" />
                            <input type="text" name="instagram" value={formData.instagram} onChange={handleChange} className="bg-transparent outline-none text-xs w-full font-medium" placeholder="instagram" />
                        </div>
                        <div className="flex items-center gap-2 p-3 bg-slate-50 rounded-xl border border-slate-100">
                            <Globe size={16} className="text-slate-400" />
                            <input type="url" name="site" value={formData.site} onChange={handleChange} className="bg-transparent outline-none text-xs w-full font-medium" placeholder="Website" />
                        </div>
                    </div>
                </section>

                <button
                    type="submit" disabled={isLoading || semAlteracoes}
                    title={semAlteracoes ? "Nenhuma alteração para salvar" : undefined}
                    className="w-full py-5 bg-red-600 hover:bg-red-700 text-white font-black rounded-[24px] shadow-xl shadow-red-100 transition-all uppercase text-xs tracking-widest flex items-center justify-center gap-2 disabled:opacity-50 disabled:cursor-not-allowed"
                >
                    {isLoading ? <Loader2 className="animate-spin" size={18} /> : <Save size={18} />}
                    {initialData ? "Salvar Alterações" : "Salvar Startup"}
                </button>
            </div>
        </form>
    );
}