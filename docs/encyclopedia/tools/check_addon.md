[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 15](../15-skills-plugins-and-command-dictionary.md)

# `check_addon`

Build and inspect a Blender extension package. Use `$blender-addon-development` in Codex.

> Check my reviewed add-on template and report missing manifest fields.

![Follow a request from a plain-language goal to a named skill, a tool setting and a review.](../plates/15.svg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool check_addon -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--source-dir` | directory containing blender_manifest.toml · required, text | Use `--source-dir my_extension/` for the check_addon example. Check the result against the original. |
| `--exercise` | import reviewed code and test two register/unregister cycles · sets exercise to True | Try `--exercise` with check_addon on a copy. Report what changes when the switch is omitted. |
