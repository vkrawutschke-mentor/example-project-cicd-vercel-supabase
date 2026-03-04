"use client";

import { useState } from "react";
import { createClient } from "@/utils/supabase/client";
import {
  Card,
  CardContent,
  CardFooter,
  CardHeader,
  CardTitle,
} from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Copy, Check, Trash2 } from "lucide-react";

export interface Prompt {
  id: string;
  title: string;
  content: string;
  tags: string[];
  created_at: string;
}

interface PromptCardProps {
  prompt: Prompt;
  onDelete: (id: string) => void;
}

export function PromptCard({ prompt, onDelete }: PromptCardProps) {
  const [copied, setCopied] = useState(false);
  const [deleting, setDeleting] = useState(false);

  async function handleCopy() {
    await navigator.clipboard.writeText(prompt.content);
    setCopied(true);
    setTimeout(() => setCopied(false), 2000);
  }

  async function handleDelete() {
    setDeleting(true);
    const supabase = createClient();
    const { error } = await supabase
      .from("prompts")
      .delete()
      .eq("id", prompt.id);
    if (!error) {
      onDelete(prompt.id);
    }
    setDeleting(false);
  }

  return (
    <Card className="flex flex-col h-full hover:border-muted-foreground/30 transition-colors">
      <CardHeader className="pb-2">
        <CardTitle className="text-base leading-snug">{prompt.title}</CardTitle>
      </CardHeader>
      <CardContent className="flex-1">
        <p className="text-sm text-muted-foreground line-clamp-4 leading-relaxed">
          {prompt.content}
        </p>
      </CardContent>
      <CardFooter className="flex flex-col gap-3 pt-3">
        {prompt.tags.length > 0 && (
          <div className="flex flex-wrap gap-1.5 w-full">
            {prompt.tags.map((tag) => (
              <Badge key={tag} variant="secondary" className="text-xs">
                {tag}
              </Badge>
            ))}
          </div>
        )}
        <div className="flex gap-2 w-full">
          <Button
            size="sm"
            variant="outline"
            className="flex-1 gap-2"
            onClick={handleCopy}
          >
            {copied ? (
              <>
                <Check className="h-3.5 w-3.5" />
                Copied
              </>
            ) : (
              <>
                <Copy className="h-3.5 w-3.5" />
                Copy
              </>
            )}
          </Button>
          <Button
            size="sm"
            variant="ghost"
            className="text-muted-foreground hover:text-destructive"
            onClick={handleDelete}
            disabled={deleting}
            aria-label="Delete prompt"
          >
            <Trash2 className="h-3.5 w-3.5" />
          </Button>
        </div>
      </CardFooter>
    </Card>
  );
}
