[Dictionary](../15-skills-plugins-and-command-dictionary.md) · [Chapter 05](../05-lighting-and-atmosphere.md)

# `scene_mood`

Set the sky, directional lighting, fog and grade. Use `$blender-weather-fx` in Codex.

> Light the cabin at blue_hour and preserve its window lights.

![Above — overcast, low warm sunlight and blue hour. Below — moonlight, fog and lightning.](../plates/5.jpg)

## Inspect the accepted options

From your Codex home directory with Python and Blender available, run this help command. It does not process a project.

~~~powershell
python skills/blender-core/scripts/run_in_blender.py --tool scene_mood -- --help
~~~

## Options and example requests

The prompts below are follow-ups to the example above. A list separated by dots gives accepted choices. Do not enter the dots.

| Keyword | What it means | Example prompt |
|---|---|---|
| `--time` | Set the time of day. `afternoon` · `blue_hour` · `golden` · `moonless` · `morning` · `night` · `noon` · `sunrise` · `sunset` | Use scene_mood with --time afternoon on a test copy and show the result. |
| `--mood` | Select an atmospheric treatment. `cyberpunk` · `desert` · `horror` · `none` · `underwater` | Use scene_mood with --mood cyberpunk on a test copy and show the result. |
| `--elevation` | Adjust the vertical angle · number | Use `--elevation 15` for the scene_mood example. Check the result against the original. |
| `--heading` | Set the horizontal sun direction · number | Use `--heading 90` for the scene_mood example. Check the result against the original. |
| `--overcast` | Adjust cloud coverage · number | Use `--overcast 0.65` for the scene_mood example. Check the result against the original. |
| `--fog-visibility` | Choose the distance at which haze obscures detail · number | Use `--fog-visibility 250` for the scene_mood example. Check the result against the original. |
| `--fog-height` | Adjust the height of the fog layer · number | Use `--fog-height 20` for the scene_mood example. Check the result against the original. |
| `--fog-color` | Tint the atmospheric scattering · 3 values, number | Use `--fog-color 0.7 0.8 0.9` for the scene_mood example. Check the result against the original. |
| `--fog-anisotropy` | Control forward scattering · number | Use `--fog-anisotropy 0.35` for the scene_mood example. Check the result against the original. |
| `--moon-elevation` | Raise or lower the moon · number | Use `--moon-elevation 30` for the scene_mood example. Check the result against the original. |
| `--city-glow` | Adjust ambient urban sky brightness · number | Use `--city-glow 0.1` for the scene_mood example. Check the result against the original. |
| `--stars` | Control star visibility · number | Use `--stars 0.6` for the scene_mood example. Check the result against the original. |
| `--no-grade` | Leave the color grade unchanged · sets grade to False | Try `--no-grade` with scene_mood on a copy. Report what changes when the switch is omitted. |
| `--use-exposure` | Apply the lighting exposure setting · sets use_exposure to True | Try `--use-exposure` with scene_mood on a copy. Report what changes when the switch is omitted. |
| `--keep-view` | Preserve the current view transform · sets keep_view to True | Try `--keep-view` with scene_mood on a copy. Report what changes when the switch is omitted. |
| `--save` | Save the successful result as a separate Blender file · text | Use scene_mood and save the result to scene_mood_review.blend with --save. |

## Value guide

| Keyword | What it means | Example prompt |
|---|---|---|
| `--time afternoon` | Angle the daylight for late-day shadows. | For scene_mood, use `--time afternoon` on a copy. Angle the daylight for late-day shadows and compare with the baseline. |
| `--time blue_hour` | Cool the sky just after sunset. | For scene_mood, use `--time blue_hour` on a copy. Cool the sky just after sunset and compare with the baseline. |
| `--time golden` | Create warm low-angle light. | For scene_mood, use `--time golden` on a copy. Create warm low-angle light and compare with the baseline. |
| `--time moonless` | Keep the moon out of the sky. | For scene_mood, use `--time moonless` on a copy. Keep the moon out of the sky and compare with the baseline. |
| `--time morning` | Light the scene early in the day. | For scene_mood, use `--time morning` on a copy. Light the scene early in the day and compare with the baseline. |
| `--time night` | Balance night sky and moonlight. | For scene_mood, use `--time night` on a copy. Balance night sky and moonlight and compare with the baseline. |
| `--time noon` | Place the sun high for short shadows. | For scene_mood, use `--time noon` on a copy. Place the sun high for short shadows and compare with the baseline. |
| `--time sunrise` | Catch the first low daylight. | For scene_mood, use `--time sunrise` on a copy. Catch the first low daylight and compare with the baseline. |
| `--time sunset` | Warm the horizon at the end of day. | For scene_mood, use `--time sunset` on a copy. Warm the horizon at the end of day and compare with the baseline. |
| `--mood cyberpunk` | Contrast colored city light with deep shadows. | For scene_mood, use `--mood cyberpunk` on a copy. Contrast colored city light with deep shadows and compare with the baseline. |
| `--mood desert` | Create dry, sun-bleached terrain. | For scene_mood, use `--mood desert` on a copy. Create dry, sun-bleached terrain and compare with the baseline. |
| `--mood horror` | Build a low-key ominous atmosphere. | For scene_mood, use `--mood horror` on a copy. Build a low-key ominous atmosphere and compare with the baseline. |
| `--mood none` | Remove the extra mood treatment. | For scene_mood, use `--mood none` on a copy. Remove the extra mood treatment and compare with the baseline. |
| `--mood underwater` | Suggest filtered light beneath water. | For scene_mood, use `--mood underwater` on a copy. Suggest filtered light beneath water and compare with the baseline. |
