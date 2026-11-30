export function SkeletonGrid({ count = 4 }: { count?: number }) {
    return (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
            {[...Array(count)].map((_, i) => (
                <div key={i} className="h-64 bg-white rounded-2xl border border-gray-200/80 p-6 space-y-4 animate-pulse">
                    <div className="flex gap-4">
                        <div className="w-16 h-16 rounded-xl bg-gray-100" />
                        <div className="flex-1 space-y-2 pt-1">
                            <div className="h-3 w-1/3 rounded bg-gray-100" />
                            <div className="h-4 w-3/4 rounded bg-gray-100" />
                        </div>
                    </div>
                    <div className="h-3 w-full rounded bg-gray-100" />
                    <div className="h-3 w-5/6 rounded bg-gray-100" />
                </div>
            ))}
        </div>
    );
}
