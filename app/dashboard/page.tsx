import { redirect } from "next/navigation";
import { createClient } from "@/utils/supabase/server";
import { PromptGrid } from "@/components/PromptGrid";
import { Button } from "@/components/ui/button";
import { Separator } from "@/components/ui/separator";
import type { Prompt } from "@/components/PromptCard";
import { LogOut } from "lucide-react";

async function signOut() {
  "use server";
  const { createClient } = await import("@/utils/supabase/server");
  const supabase = await createClient();
  await supabase.auth.signOut();
  redirect("/login");
}

export default async function DashboardPage() {
  const supabase = await createClient();

  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    redirect("/login");
  }

  const { data: prompts } = await supabase
    .from("prompts")
    .select("id, title, content, tags, created_at")
    .order("created_at", { ascending: false });

  return (
    <div className="min-h-screen bg-background">
      <header className="border-b">
        <div className="max-w-6xl mx-auto px-4 sm:px-6 h-16 flex items-center justify-between">
          <div>
            <h1 className="text-lg font-semibold">Prompt Library</h1>
            <p className="text-xs text-muted-foreground">{user.email}</p>
          </div>
          <form action={signOut}>
            <Button variant="ghost" size="sm" className="gap-2" type="submit">
              <LogOut className="h-4 w-4" />
              Sign out
            </Button>
          </form>
        </div>
      </header>

      <main className="max-w-6xl mx-auto px-4 sm:px-6 py-8">
        <div className="mb-6">
          <h2 className="text-2xl font-bold tracking-tight">My Prompts</h2>
          <p className="text-muted-foreground mt-1">
            {prompts?.length ?? 0} prompt{prompts?.length !== 1 ? "s" : ""}{" "}
            saved
          </p>
        </div>
        <Separator className="mb-6" />
        <PromptGrid initialPrompts={(prompts as Prompt[]) ?? []} />
      </main>
    </div>
  );
}
