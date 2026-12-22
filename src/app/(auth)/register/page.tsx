import type { Metadata } from "next";
import { createClient } from "@/lib/supabase/server";
import RegisterForm from "./RegisterForm";

export const metadata: Metadata = {
  title: "Daftar Akun",
  description: "Daftar akun PuslatTrack untuk atlet dan pelatih",
};

export const dynamic = "force-dynamic";

export default async function RegisterPage() {
  const supabase = await createClient();

  let cabor: { id: string; nama: string }[] = [];
  try {
    const { data, error } = await supabase
      .from("cabang_olahraga")
      .select("id, nama")
      .order("nama");
    if (error) {
      console.error(
        "Gagal memuat daftar cabor:",
        error.code,
        error.message,
        error.details
      );
      cabor = [];
    } else {
      cabor = data ?? [];
    }
  } catch (err) {
    console.error("Gagal memuat daftar cabor:", err);
    cabor = [];
  }

  return <RegisterForm cabor={cabor} />;
}
