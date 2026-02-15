#!/usr/bin/env bash
set -e

cd ~/arqapp

npm install lucide-react clsx tailwind-merge

mkdir -p src/components src/lib src/app/api/suggest src/app/api/story src/app/workspace

cat > src/app/page.tsx << 'EOP'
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
EOP

cat > src/lib/styles.ts << 'EOP'
export const STYLE_SUGGESTIONS = [
"Modern Minimalist",
"Mediterranean Contemporary",
"Warm Japandi",
];
EOP

cat > src/app/api/suggest/route.ts << 'EOP'
import { NextResponse } from "next/server";
import { STYLE_SUGGESTIONS } from "@/lib/styles";

export async function POST() {
return NextResponse.json({ suggestions: STYLE_SUGGESTIONS });
}
EOP

cat > src/app/api/story/route.ts << 'EOP'
import { NextResponse } from "next/server";

export async function POST(req: Request) {
const body = await req.json().catch(() => ({}));
const style = body?.style || "Modern Minimalist";

const story = `Este espacio propone una estética ${style} con foco en luz natural, materiales nobles y circulación limpia. La composición prioriza funcionalidad diaria y una atmósfera cálida para vivir y recibir invitados.`;

return NextResponse.json({ story });
}
EOP

cat > src/app/workspace/page.tsx << 'EOP'
"use client";

import { useState } from "react";

export default function WorkspacePage() {
const [files, setFiles] = useState<File[]>([]);
const [suggestions, setSuggestions] = useState<string[]>([]);
const [selectedStyle, setSelectedStyle] = useState("");
const [story, setStory] = useState("");

async function getSuggestions() {
const res = await fetch("/api/suggest", { method: "POST" });
const data = await res.json();
setSuggestions(data.suggestions || []);
if (data.suggestions?.length) setSelectedStyle(data.suggestions[0]);
}

async function generateStory() {
const res = await fetch("/api/story", {
method: "POST",
headers: { "Content-Type": "application/json" },
body: JSON.stringify({ style: selectedStyle }),
});
const data = await res.json();
setStory(data.story || "");
}

return (
<main className="min-h-screen p-8 bg-neutral-100">
<div className="max-w-5xl mx-auto space-y-6">
<h1 className="text-3xl font-semibold">ArqApp Workspace</h1>

<section className="bg-white rounded-2xl p-5 shadow-sm space-y-4">
<h2 className="text-xl font-medium">1) Subir fotos del espacio</h2>
<input
type="file"
multiple
accept="image/*"
onChange={(e) => setFiles(Array.from(e.target.files || []))}
/>
<p className="text-sm text-neutral-600">{files.length} archivos cargados</p>
</section>

<section className="bg-white rounded-2xl p-5 shadow-sm space-y-4">
<h2 className="text-xl font-medium">2) Smart Suggest</h2>
<button onClick={getSuggestions} className="px-4 py-2 rounded-lg bg-black text-white">
Obtener sugerencias
</button>
<div className="flex gap-2 flex-wrap">
{suggestions.map((s) => (
<button
key={s}
onClick={() => setSelectedStyle(s)}
className={`px-3 py-2 rounded-lg border ${selectedStyle === s ? "bg-black text-white" : "bg-white"}`}
>
{s}
</button>
))}
</div>
</section>

<section className="bg-white rounded-2xl p-5 shadow-sm space-y-4">
<h2 className="text-xl font-medium">3) Design Story</h2>
<button onClick={generateStory} className="px-4 py-2 rounded-lg bg-black text-white">
Generar Story
</button>
{story && <p className="text-neutral-800">{story}</p>}

</section>
</div>
</main>
);
}
EOP

npm run build
echo "V1 base lista ✅"
