# JustSayItRecipes

[![CI](https://github.com/omlins/JustSayItRecipes.jl/actions/workflows/CI.yml/badge.svg?branch=main)](https://github.com/omlins/JustSayItRecipes.jl/actions/workflows/CI.yml?query=branch%3Amain)
[![Coverage](https://codecov.io/gh/omlins/JustSayItRecipes.jl/branch/main/graph/badge.svg)](https://codecov.io/gh/omlins/JustSayItRecipes.jl)

> :warning: This repository, JustSayItRecipes, is the official and  platform for sharing command dictionaries defining the assembly of personalized voice assistants using JustSayIt. A talk on "Quick Assembly of Personalized Voice Assistants with JustSayIt" was presented at JuliaCon 2023 conference: [video of the talk](https://www.youtube.com/watch?v=_gpH-mkrdGM), [abstract](https://pretalx.com/juliacon2023/talk/review/9MJFPDJV9DR7ANUXPSP9ZWJRFWSE83EY)

> :warning: JustSayIt was first presented at JuliaCon 2022: [paper](https://doi.org/10.21105/jcon.00121), [video of the talk](https://www.youtube.com/watch?v=W7oQb7pLc04), [abstract](https://pretalx.com/juliacon-2022/talk/H3N8UN)

> :warning: A third talk, "Enhancing Deterministic Voice Control with LLM Interaction", was given at JuliaCon 2025: [video of the talk](https://www.youtube.com/watch?v=vXLIbWyvIGo), [abstract](https://pretalx.com/juliacon-2025/talk/SURQTD)

JustSayItRecipes is also a minimal tool suite for editing and using [JustSayIt](https://github.com/omlins/JustSayIt.jl) recipes. To get started with JustSayItRecipes and [JustSayIt](https://github.com/omlins/JustSayIt.jl), see the Quick Start in the [JustSayIt documentation](https://omlins.github.io/JustSayIt.jl):
[![Preview](https://github.com/omlins/JustSayIt.jl/blob/main/docs/preview.png)](https://omlins.github.io/JustSayIt.jl/)

## Release automation

TagBot creates draft releases for versions registered in the Julia General registry. After merging workflow changes, open [Actions → TagBot](https://github.com/omlins/JustSayItRecipes.jl/actions/workflows/TagBot.yml), select **Run workflow**, choose `main`, and start a new run instead of re-running an older failure. TagBot checks all registered versions; the `lookback` input has no effect. A new registration is not needed.

GitHub may reject release creation with a 403 if the registered commit's workflow files differ from `main`, even when `DOCUMENTER_KEY` works. In **Settings → Environments**, create or open `tagbot-release` and set **Deployment branches and tags → Selected branches and tags** to allow only `main`. Before adding a token, verify this restriction is active and that only trusted maintainers can change `main`. Then create a short-lived fine-grained personal access token restricted to this repository with **Contents: read and write** and **Workflows: read and write**, and add it as the `TAGBOT_TOKEN` environment secret. Remove any repository-level secret with the same name. Run TagBot again. Without that secret, TagBot uses `GITHUB_TOKEN`. Once the draft is created, remove the secret and revoke the token if it is no longer needed.
