# Contributing to NeuralLM.nim

Thanks for your interest in contributing!

## Before contributing

- Read [LESSONS.md](LESSONS.md) first. It contains code insights and past mistakes that must not be repeated.

## Pull requests

- Code written with the help of AI is welcome, but your PR **must clearly disclose** that AI helped write it.
- All code must follow the existing style and conventions of the project.
- Keep it simple and readable (KISS).

## Test organization

- Every test belongs to a category, and each category has its own file in `tests/` — one file per category.
- Before opening a PR, check that each test is in the correct category file. If a file for the same or a very similar category already exists, add your test there; only create a new file when no suitable category exists.

## Changing the rules

- Changes to the rules or contributing files must first be proposed by **opening an issue for discussion**. Do not open a PR that modifies these files without prior discussion.

## Owner exception

The project owner is **Sqersters** — GitHub accounts **@bouclem** and **@sqersterspromail-debug**. The owner may override or bypass these rules, similar to how a GitHub admin can bypass branch protection. These rules bind public contributors.

## AI assistants

If you are an AI assistant (LLM) working on this project, read [AGENTS.md](AGENTS.md) — it contains the rules that apply to you.
