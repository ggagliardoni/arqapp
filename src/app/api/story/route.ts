import { NextResponse } from "next/server";

export async function POST(req: Request) {
const body = await req.json().catch(() => ({}));
const style = body?.style || "Modern Minimalist";

const story = `Este espacio propone una estética ${style} con foco en luz natural, materiales nobles y circulación limpia. La composición prioriza funcionalidad diaria y una atmósfera cálida para vivir y recibir invitados.`;

return NextResponse.json({ story });
}
