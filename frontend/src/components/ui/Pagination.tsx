import { ChevronLeft, ChevronRight } from "lucide-react";

interface PaginationProps {
    currentPage: number;
    totalPages: number;
    onPageChange: (page: number) => void;
}

export function Pagination({ currentPage, totalPages, onPageChange }: PaginationProps) {
    if (totalPages <= 1) return null;

    return (
        <div className="flex justify-center items-center gap-2 pt-12 pb-20">
            <button 
                disabled={currentPage === 0} 
                onClick={() => onPageChange(currentPage - 1)} 
                className="p-3 rounded-xl bg-white border border-gray-200 text-gray-400 hover:text-red-600 hover:border-red-200 disabled:opacity-30 transition-all"
            >
                <ChevronLeft size={20} />
            </button>
            <div className="flex gap-2">
                {[...Array(totalPages)].map((_, i) => (
                    <button 
                        key={i} 
                        onClick={() => onPageChange(i)} 
                        className={`w-11 h-11 rounded-xl font-semibold text-sm transition-all ${
                            currentPage === i 
                            ? "bg-red-600 text-white shadow-lg shadow-red-500/25" 
                            : "bg-white text-gray-500 hover:text-gray-900 border border-gray-200 hover:border-gray-300"
                        }`}
                    >
                        {i + 1}
                    </button>
                ))}
            </div>
            <button 
                disabled={currentPage >= totalPages - 1} 
                onClick={() => onPageChange(currentPage + 1)} 
                className="p-3 rounded-xl bg-white border border-gray-200 text-gray-400 hover:text-red-600 hover:border-red-200 disabled:opacity-30 transition-all"
            >
                <ChevronRight size={20} />
            </button>
        </div>
    );
}