# Projekt-Skills

Jeder Skill ist ein Unterordner mit einer `SKILL.md`:

```
skill-name/
├── SKILL.md          # Pflicht — Anweisungen + YAML-Frontmatter (name, description)
├── reference.md      # Optional
└── scripts/          # Optional — Hilfsskripte
```

Skills werden vom Agenten automatisch erkannt, wenn die `description` zum Auftrag passt.

**Beispiel-Frontmatter:**

```yaml
---
name: mein-skill
description: Kurz wann dieser Skill genutzt werden soll. Konkret formulieren.
---
```
