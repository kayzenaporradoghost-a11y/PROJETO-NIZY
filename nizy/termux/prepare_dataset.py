#!/usr/bin/env python3
"""Valida e normaliza exemplos JSONL de conversação para etapas futuras de SFT."""
import json, pathlib, sys
src = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else "conversations.jsonl")
dst = pathlib.Path(sys.argv[2] if len(sys.argv) > 2 else "nizy-sft-clean.jsonl")
count = 0
with src.open(encoding="utf-8") as fin, dst.open("w", encoding="utf-8") as fout:
    for line_no, line in enumerate(fin, 1):
        if not line.strip():
            continue
        try:
            row = json.loads(line)
        except json.JSONDecodeError as exc:
            raise SystemExit(f"Linha {line_no}: JSON inválido: {exc}")
        messages = row.get("messages")
        if not isinstance(messages, list) or len(messages) < 2:
            raise SystemExit(f"Linha {line_no}: esperado messages com pelo menos 2 itens")
        clean = []
        for msg in messages:
            role, content = msg.get("role"), msg.get("content")
            if role not in {"system", "user", "assistant"} or not isinstance(content, str) or not content.strip():
                raise SystemExit(f"Linha {line_no}: mensagem inválida")
            clean.append({"role": role, "content": content.strip()})
        if clean[-1]["role"] != "assistant":
            raise SystemExit(f"Linha {line_no}: a última mensagem precisa ser assistant")
        fout.write(json.dumps({"messages": clean}, ensure_ascii=False) + "\n")
        count += 1
print(f"{count} conversas válidas gravadas em {dst}")
