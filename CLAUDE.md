# Claude Code entry point

Claude Code loads this file in every session. It is the entry point only; the rules live elsewhere.

1. Read [AGENTS.md](AGENTS.md). It is binding for every agent and every human.
2. Then read your role contract:
   - Interactive session with a human: you are that human's **supervisor**. Follow
     [agent/SUPERVISOR_INSTRUCTIONS.md](agent/SUPERVISOR_INSTRUCTIONS.md) and the human's personal
     instructions in `CLAUDE.local.md`. If `CLAUDE.local.md` is missing, offer the onboarding from
     [GETTING_STARTED.md](GETTING_STARTED.md) before other work.
   - Coder run in the pipeline: follow [agent/CODER_INSTRUCTIONS.md](agent/CODER_INSTRUCTIONS.md); the
     pipeline names it explicitly.

Personal settings (explanation depth, merge policy, owner label, work areas) belong in
`CLAUDE.local.md`, never in this file.
