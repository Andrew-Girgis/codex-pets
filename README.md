# Codex Pets

## Doodle Bob

![Doodle Bob](previews/doodlebob.gif)

Mee hoy minoy! A pencil-wielding, scribbly DoodleBob-style digital pet with funny facial expressions for every state. You doodle! Me SpongeBob!

## Figaro

![Figaro](previews/figaro.gif)

Figaro is a compact domestic black shorthair cat with green-yellow eyes, pointed ears, white whiskers, and glossy black fur.

## Milo

![Milo](previews/milo.gif)

Milo is a Coton de Tulear dog with fluffy white fur, warm tan ears, dark expressive eyes, a black nose, and a playful tongue-out smile.

## Sukuna

![Sukuna](previews/sukuna.gif)

A compact chibi digital pet of early-series Sukuna possessing Yuji's body, with pink hair, black tattoos, and an idle pose on a throne of skulls.

## What Are Codex Pets?

Codex pets are small animated companions for the Codex app. Each pet is packaged as a folder containing a `pet.json` metadata file and a `spritesheet.webp` atlas. The spritesheet is arranged as a `1536x1872` image with `8 x 9` frames of `192x208` pixels. Each row represents a behavior state such as idle, running, waving, jumping, failed, waiting, and review.

This repository collects the pet packages and animated previews. The previews in `previews/` are generated from the spritesheets with `scripts/build-preview-gifs.sh`.
