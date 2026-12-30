[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 01](../01-getting-started-and-writing-prompts.md)

# `env_report`

Inspect the current Blender runtime and scene. Use `$blender-core` in Codex.

> Report the Blender version, render engines and scene units.

![A brief in four decisions. Name the subject, choose a palette, set a limit and check delivery.](../plates/1.svg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool env_report -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--limit` | include up to N view-layer objects, sorted by name · default `0`, integer | Use `--limit 20` for the env_report example. Check the result against the original. |
| `--match` | case-sensitive object glob (default limit 20 when filtering) · default `*`, text | Use `--match Radio*` for the env_report example. Check the result against the original. |
