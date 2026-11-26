---
layout: page
title: Frontier coding agents in NetHack and Caves of Qud
description: A sandboxed, fully logged harness for evaluating frontier coding agents in long-horizon games (PhD work in progress)
importance: 3
---

<!-- MEDIA PLACEHOLDER: a short clip of an agent campaign (e.g. a ttyrec replay or Caves of Qud session) would go here. -->

*Work in progress (PhD thesis, Chapter 4). Results are forthcoming and not reported here yet.*

Frontier coding agents have been reported to play NetHack with a harness they write themselves. Such one-off runs are hard to interpret: did the agent succeed because of game knowledge it memorised, because it could search the web, because of its harness, or something else?

To answer this in a controlled way, I built a reproducible evaluation setup:

- **Sandboxed Docker harness:** an orchestrator plus three containers: the agent (running OpenAI Codex as a non-root user), a logging relay that is the agent's only route to the internet, and the game.
- **Open-book vs closed-book:** the relay allows or blocks web search, separating what the agent knows from what it can look up.
- **Two games:** NetHack 3.6.7 (over SSH with ttyrec recording) and Caves of Qud, which is less documented and is played through a custom TCP text-interface plugin. Caves of Qud helps separate memorised knowledge from reasoning.
- **Full logging and budgets:** time-aligned logs, environment snapshots and a fixed token budget per campaign.

I have run 18 open-book and closed-book campaigns across the two games. The trajectory analysis is ongoing.
