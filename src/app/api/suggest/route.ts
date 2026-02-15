import { NextResponse } from "next/server";
import { STYLE_SUGGESTIONS } from "@/lib/styles";

export async function POST() {
return NextResponse.json({ suggestions: STYLE_SUGGESTIONS });
}
