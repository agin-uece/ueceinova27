import { ElementType } from "react";

interface ResultsHeaderProps {
    icon: ElementType;
    iconClassName?: string;
    total: number;
    label?: string;
}

export function ResultsHeader({ icon: Icon, iconClassName = "text-indigo-600", total, label = "Total de resultados encontradas" }: ResultsHeaderProps) {
    return (
        <div className="flex items-center gap-4 mb-10">
            <div className="flex items-center gap-3 shrink-0">
                <Icon className={iconClassName} size={18} strokeWidth={1.75} />
                <p className="text-[11px] text-gray-500 uppercase tracking-[0.18em]">
                    {label}: <span className="text-gray-900 font-semibold">{String(total).padStart(2, "0")}</span>
                </p>
            </div>
            <div className="h-px flex-1 bg-gradient-to-r from-gray-200 to-transparent" />
        </div>
    );
}
