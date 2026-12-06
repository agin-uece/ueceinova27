import { LucideIcon } from "lucide-react";

export const InfoItem = ({ icon: Icon, label, value, colorClass = "text-blue-600" }: { icon: LucideIcon | any, label: string, value: any, colorClass?: string }) => {
    if (!value) return null;
    return (
        <div className="flex items-start gap-3 p-4 bg-slate-50/70 rounded-xl border border-gray-200/70 transition-colors hover:border-gray-300 min-w-0">
            <div className={`p-2 bg-white rounded-lg border border-gray-200/80 shrink-0 ${colorClass}`}>
                <Icon size={18} />
            </div>
            <div className="min-w-0 flex-1">
                <p className="text-[10px] text-gray-400 uppercase tracking-[0.16em] mb-1">{label}</p>
                <p className="text-sm text-gray-800 font-medium break-words [overflow-wrap:anywhere] leading-snug">
                    {value}
                </p>
            </div>
        </div>
    );
};

export const Tag = ({ children, color = "bg-gray-100 text-gray-600 border-gray-200" }: { children: React.ReactNode, color?: string }) => (
    <span className={`inline-block max-w-full px-2.5 py-1 rounded-full text-[10px] font-medium uppercase tracking-[0.14em] border break-words ${color}`}>
        {children}
    </span>
);

export const SectionHeader = ({ icon: Icon, title, colorClass }: { icon: LucideIcon | any, title: string, colorClass: string }) => (
    <div className="flex items-center gap-3 mb-6 min-w-0">
        <div className={`p-2 rounded-lg shrink-0 ${colorClass}`}><Icon size={18} strokeWidth={1.75} /></div>
        <h2 className="text-lg font-semibold tracking-tight text-gray-900 break-words">{title}</h2>
        <div className="h-px flex-1 bg-gradient-to-r from-gray-200 to-transparent" />
    </div>
);