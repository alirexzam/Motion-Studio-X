[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 07](../07-character-creation.md)

# `groom`

Generate hair curves or hair cards. Use `$blender-hair-grooming` in Codex.

> Groom short curled hair on Scalp and preview a card version.

![Base form, detailed sculpt and textured portrait. Compare the jaw, hairline and collar.](../plates/7.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool groom -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--surface` | Select the surface that grows hair · text | Use `--surface Scalp` for the groom example. Check the result against the original. |
| `--cards` | hair curves object to convert to cards · text | Use `--cards Hair` for the groom example. Check the result against the original. |
| `--mask` | surface vertex group = density mask · text | Use `--mask Density` for the groom example. Check the result against the original. |
| `--density` | Set the concentration of generated elements · default `2000.0`, number | Use `--density 2000.0` for the groom example. Check the result against the original. |
| `--children` | Set the density of child strands · default `100000.0`, number | Use `--children 100000.0` for the groom example. Check the result against the original. |
| `--viewport` | Control the fraction displayed while editing · default `0.2`, number | Use `--viewport 0.2` for the groom example. Check the result against the original. |
| `--length` | Set the strand length · default `0.12`, number | Use `--length 0.12` for the groom example. Check the result against the original. |
| `--points` | Set the control point count along each strand · default `12`, integer | Use `--points 12` for the groom example. Check the result against the original. |
| `--clump` | Group nearby strands into locks · default `0.5`, number | Use `--clump 0.5` for the groom example. Check the result against the original. |
| `--curl` | Control strand curvature · default `0.0`, number | Use `--curl 0.0` for the groom example. Check the result against the original. |
| `--droop` | Control how much the strands sag · default `0.8`, number | Use `--droop 0.8` for the groom example. Check the result against the original. |
| `--noise` | Add irregular variation to strands · default `0.003`, number | Use `--noise 0.003` for the groom example. Check the result against the original. |
| `--radius` | Set strand thickness · default `5e-05`, number | Use `--radius 5e-05` for the groom example. Check the result against the original. |
| `--melanin` | Adjust natural hair pigment · default `0.65`, number | Use `--melanin 0.65` for the groom example. Check the result against the original. |
| `--redness` | Shift hair color toward red · default `0.1`, number | Use `--redness 0.1` for the groom example. Check the result against the original. |
| `--roughness` | Broaden the highlights on the hair · default `0.3`, number | Use `--roughness 0.3` for the groom example. Check the result against the original. |
| `--seed` | Fix the random pattern for repeatable comparisons · default `0`, integer | Use `--seed 42` for the groom example. Check the result against the original. |
| `--card-count` | Set the number of hair cards · default `120`, integer | Use `--card-count 120` for the groom example. Check the result against the original. |
| `--card-width` | Control the width of each card · default `0.012`, number | Use `--card-width 0.012` for the groom example. Check the result against the original. |
| `--atlas-columns` | Arrange hair textures across atlas columns · default `8`, integer | Use `--atlas-columns 8` for the groom example. Check the result against the original. |
| `--atlas-res` | Set the atlas pixel resolution · default `1024`, integer | Use `--atlas-res 1024` for the groom example. Check the result against the original. |
| `--name` | Name the generated result · default `Hair`, text | Use `--name Review` for the groom example. Check the result against the original. |
| `--out` | Choose a new output path · default `//textures`, text | Send the groom output to a new review path with --out and keep the original. |
| `--save` | Save the successful result as a separate Blender file · text | Use groom and save the result to groom_review.blend with --save. |
