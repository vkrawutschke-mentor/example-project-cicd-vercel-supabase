"use client";

import { useState, useEffect } from "react";
import { PromptCard, type Prompt } from "./PromptCard";
import { AddPromptDialog } from "./AddPromptDialog";
import { SearchBar } from "./SearchBar";
import { BookOpen } from "lucide-react";
import { createClient } from "@/utils/supabase/client";

interface PromptGridProps {
  initialPrompts: Prompt[];
}

export function PromptGrid({ initialPrompts }: PromptGridProps) {
  const [prompts, setPrompts] = useState<Prompt[]>(initialPrompts);
  const [search, setSearch] = useState("");
  const [debouncedSearch, setDebouncedSearch] = useState("");
  const [searchResults, setSearchResults] = useState<Prompt[] | null>(null);
  const [isSearching, setIsSearching] = useState(false);

  // Debounce search input by 300ms
  useEffect(() => {
    const timer = setTimeout(() => {
      setDebouncedSearch(search);
    }, 300);
    return () => clearTimeout(timer);
  }, [search]);

  // Run RPC when debounced search changes
  useEffect(() => {
    if (debouncedSearch.trim() === "") {
      setSearchResults(null);
      return;
    }

    const supabase = createClient();
    setIsSearching(true);

    supabase
      .rpc("search_prompts", { query: debouncedSearch })
      .then(({ data }) => {
        setSearchResults((data as Prompt[]) ?? []);
      })
      .then(() => setIsSearching(false), () => setIsSearching(false));
  }, [debouncedSearch]);

  function handleAdd(prompt: Prompt) {
    setPrompts((prev) => [prompt, ...prev]);
  }

  function handleDelete(id: string) {
    setPrompts((prev) => prev.filter((p) => p.id !== id));
    setSearchResults((prev) => prev?.filter((p) => p.id !== id) ?? null);
  }

  const displayed = searchResults ?? prompts;

  return (
    <div className="space-y-6">
      <div className="flex flex-col sm:flex-row gap-3">
        <div className="flex-1">
          <SearchBar value={search} onChange={setSearch} />
        </div>
        <AddPromptDialog onAdd={handleAdd} />
      </div>

      {displayed.length === 0 && !isSearching ? (
        <div className="flex flex-col items-center justify-center py-24 text-center space-y-4">
          <div className="rounded-full bg-muted p-4">
            <BookOpen className="h-8 w-8 text-muted-foreground" />
          </div>
          {prompts.length === 0 ? (
            <>
              <h3 className="text-lg font-medium">Your library is empty</h3>
              <p className="text-muted-foreground text-sm max-w-xs">
                Save your first AI prompt to get started. You&apos;ll be able to
                search and copy them in seconds.
              </p>
            </>
          ) : (
            <>
              <h3 className="text-lg font-medium">No prompts found</h3>
              <p className="text-muted-foreground text-sm">
                Try a different search term.
              </p>
            </>
          )}
        </div>
      ) : (
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
          {displayed.map((prompt) => (
            <PromptCard
              key={prompt.id}
              prompt={prompt}
              onDelete={handleDelete}
            />
          ))}
        </div>
      )}
    </div>
  );
}
