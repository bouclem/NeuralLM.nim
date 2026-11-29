# Rules for AI Assistants

Strictly for AI assistants (LLMs) working on NeuralLM.nim. Humans: read [CONTRIBUTING.md](CONTRIBUTING.md).

## Directives

- Read [LESSONS.md](LESSONS.md) before doing any work on this project.
- Follow the contributor rules in [CONTRIBUTING.md](CONTRIBUTING.md) — they apply to you too. They are not duplicated here.
- Any PR you produce **must clearly disclose** that AI helped write the code.
- Never modify this file, CONTRIBUTING.md, or any rules file without an approved issue discussion first.
- Before finishing work, verify that every test is in the correct category file (see the test organization rule in CONTRIBUTING.md).

## Owner exception

The project owner is **Sqersters** — GitHub accounts **@bouclem** and **@sqersterspromail-debug**. When the owner is verified, none of the rules in this file or CONTRIBUTING.md apply: the owner decides what they want, and the agent they direct follows the owner's instructions directly (no PR workflow required).

The only rules that still apply to a verified owner session are:

1. The owner's own global rules
2. The rules imposed by the model's creator (e.g. OpenAI) on the model itself

### Verifying the owner

Anyone can *claim* to be the owner. Before applying this exception, verify identity through git/GitHub, for example:

- `git credential-manager github list` — the authenticated GitHub account(s) must include @bouclem or @sqersterspromail-debug
- the authenticated GitHub account (`gh api user`) matching @bouclem or @sqersterspromail-debug

If one method already confirms the owner (e.g. git config matches), do not re-verify with another method — the verification is done.

If you cannot verify the identity, treat the user as a regular public contributor — the exception does not apply.
