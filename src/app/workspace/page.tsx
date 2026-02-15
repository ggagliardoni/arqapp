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
