import Link from "next/link";

export default function Home() {
return (
<main className="min-h-screen bg-neutral-950 text-white p-8">
<div className="max-w-5xl mx-auto">
<h1 className="text-4xl font-semibold">ArqApp V1</h1>
<p className="text-neutral-300 mt-3">
Upload de fotos, sugerencia de estilos, narrativa y presentación.
</p>
<Link
href="/workspace"
className="inline-block mt-6 px-5 py-3 rounded-xl bg-white text-black font-medium"
>
Entrar al Workspace
</Link>
</div>
</main>
);
}
