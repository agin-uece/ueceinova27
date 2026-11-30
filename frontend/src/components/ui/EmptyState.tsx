import { ElementType } from "react";

interface EmptyStateProps {
    icon: ElementType;
    title: string;
    description?: string;
}

export function EmptyState({ icon: Icon, title, description }: EmptyStateProps) {
    return (
        <div className="relative overflow-hidden bg-white rounded-3xl px-6 py-24 md:py-28 border border-dashed border-gray-300 text-center">
            <div className="pointer-events-none absolute inset-0 bg-grid-light mask-fade" />
            <div className="relative">
                <div className="w-16 h-16 mx-auto mb-6 rounded-2xl border border-gray-200 bg-slate-50 flex items-center justify-center">
                    <Icon size={28} strokeWidth={1.5} className="text-gray-400" />
                </div>
                <h3 className="text-2xl font-semibold tracking-tight text-gray-900">{title}</h3>
                {description && <p className="text-gray-500 text-sm mt-2">{description}</p>}
            </div>
        </div>
    );
}
