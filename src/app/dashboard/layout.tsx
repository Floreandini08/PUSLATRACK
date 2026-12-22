import { redirect } from "next/navigation";
import { getSession } from "@/lib/auth";
import DashboardShell from "@/components/dashboard/DashboardShell";

export default async function DashboardLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  const session = await getSession();

  if (!session) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-slate-50 p-6">
        <div className="max-w-md w-full bg-white rounded-xl shadow p-6 text-center space-y-4">
          <h1 className="text-xl font-bold text-slate-800">
            Profil Akun Belum Ditemukan
          </h1>
          <p className="text-sm text-slate-600">
            Akun kamu sudah login, tetapi data profil di tabel{" "}
            <code className="bg-slate-100 px-1 rounded">profiles</code> belum
            tersedia atau tidak bisa dibaca.
          </p>
          <a
            href="/login"
            className="inline-block px-4 py-2 bg-slate-900 text-white rounded-lg text-sm"
          >
            Kembali ke Login
          </a>
        </div>
      </div>
    );
  }

  return (
    <DashboardShell
      role={session.profile.role}
      nama={session.profile.nama}
      cabor={session.cabor?.nama ?? null}
    >
      {children}
    </DashboardShell>
  );
}
