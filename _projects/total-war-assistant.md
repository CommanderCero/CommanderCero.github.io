---
layout: page
title: On-device game assistant for Total War
description: An agentic LLM assistant integrated into the Total War engine (IEEE CoG 2026)
importance: 2
---

<iframe src="https://www.youtube.com/embed/X2Bw30BvrHo" title="Building an AI Assistant for Total War: PHARAOH" class="rounded z-depth-1" style="width: 100%; aspect-ratio: 16 / 9; border: 0;" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" allowfullscreen></iframe>
<div class="caption">NVIDIA ACE developer deep dive: <a href="https://www.youtube.com/watch?v=X2Bw30BvrHo">Building an AI Assistant for Total War: PHARAOH</a>. The advisor is also featured on NVIDIA's <a href="https://developer.nvidia.com/ace-for-games">ACE for Games</a> page.</div>

**Paper:** D. Jeurissen, J.-E. Lee, R. Rangan, D. Çakmak. *A Game-Integrated On-Device Gaming Assistant.* IEEE Conference on Games (CoG) 2026. [IEEE Xplore](https://ieeexplore.ieee.org/abstract/document/11778793) · doi:[10.1109/CoG67430.2026.11778793](https://doi.org/10.1109/CoG67430.2026.11778793)

This page summarises what the public paper describes. It came out of my 12-month internship at Creative Assembly, where I was the main contributor on Creative Assembly's side to a joint R&D project with NVIDIA. My own parts were the game-data pipeline (turning the game's database into the documents retrieval runs on), the initial RAG prototypes, and co-developing the C++ integration into the Total War engine. The assistant's design and evaluation were team work.

### Problem

Strategy games have steep learning curves. Static onboarding is expensive to keep up to date as a game evolves, and third-party assistants rely on expensive vision models and community sources of unverified accuracy.

### What we built

An on-device game assistant for the turn-based part of *Total War: Pharaoh*. It reads game state directly from the engine, draws on developer-authored documentation and game data, and runs locally next to the game to keep query costs low.

- **Agent loop:** a small on-device LLM (Qwen3-8B, Q4_K_M quantisation) plans tool calls, reads the results and refines its answer until it is done or hits an iteration bound. It is told to refuse when the retrieved context does not support an answer.
- **Knowledge retrieval:** the game's relational database is denormalised into self-contained natural-language documents and chunked at section boundaries. Retrieval is hybrid (BM25 + semantic embeddings) with one-hop knowledge-graph expansion and cross-encoder reranking.
- **Game-state retrieval:** game state is exposed as a key-value dictionary (e.g. economy, settlements, enemy armies). The agent sees the keys and descriptions and requests only what it needs, keeping the prompt within its token budget.

### Evaluation

336 questions covering game knowledge, game-state reasoning, multi-turn conversations and out-of-scope guardrails (e.g. trick questions about things that do not exist in the game). Answers were scored 1-5 by GPT-5 as an LLM judge against human-written reference answers, and the full system was compared with 7 ablations.

- The full system scored highest across the 212 game-assistance questions (3.42 vs 3.32 for the best ablation), with the largest gain on multi-turn conversations (3.74 vs 3.44).
- Game-state questions were the hardest for every configuration.
- Stronger retrieval made refusals worse: the full system had the lowest guardrail score, because plausible but irrelevant context encourages confident wrong answers.
