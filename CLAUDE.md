# CLAUDE.md — Sara Sync server

Guidance for Claude Code (and other agents) working in this repository.

The sync server of Sara Browser: one Rust binary (`sara-sync-server`) with SQLite. The browser
([sara-os-org/sara-browser](https://github.com/sara-os-org/sara-browser)) pins this repository by
commit. SaraOS ships it as the package `sara-sync-server`
([sara-os-org/saraos](https://github.com/sara-os-org/saraos), `packages/sara-sync-server/`).

## Change what users see, change the docs

A PR that adds a feature or changes behaviour, a command, a setting or the admin screen updates
the docs in the same PR, and a saraos PR when the SaraOS docs cover it. Refactoring, build and CI
PRs need no docs.

- **This repository: the README, in four languages.** `README.md` (English, the default),
  `README.ko.md`, `README.ja.md` and `README.zh.md` change together and keep the same sections in
  the same order. Write for the person running a server: by case, in steps, short.
- **sara-os.com: the SaraOS docs.** `website/docs/<en|ko|ja|zh>/browser.html` in saraos explains
  running a sync server on SaraOS (install, HTTPS, admin screen). Open that saraos PR together
  with this one, link the two PRs and merge it after this one is released to SaraOS. Follow the
  writing rules in saraos's `CLAUDE.md` (only behaviour that has shipped, names exactly as the
  program prints them, no "not yet" lines).

## Release notes

- **GitHub release** (people who install with `install.sh`): the "Release" button writes the
  notes from the titles of the PRs merged since the last tag (`--generate-notes`). Write each PR
  title as one plain line about what changed for someone running the server.
- **sara-os.com/releases/sara-sync-server/** (SaraOS users): saraos's "릴리스" button writes
  `website/releases/<lang>/sara-sync-server.html` when it promotes the package to stable, from
  release-note fragments. So a user-visible PR here comes with a saraos PR (the docs PR above, or
  one of its own) that adds a fragment `website/releases/pending/<feature>.txt` with
  `package: sara-sync-server`, `version: <the release that has it, e.g. 0.3.3>` and one line in
  en/ko/ja/zh; format in saraos `website/releases/pending/README.md`. Merge it once that version
  is released to SaraOS, like the docs. No CHANGELOG here.
- A release that can't be undone, such as a database schema change (0.2.0's schema can't be
  opened by 0.1.0), says so in its notes.

## Privacy policy and terms

sync.sara-os.com runs this server, so the operator's privacy policy and terms on sara-os.com
(saraos `website/legal/<lang>/{privacy,terms}.html`) cover what it stores. Most PRs don't touch
them. A PR that changes what the server receives or stores (new account fields, logs, metadata),
how long it keeps it, who hosts it, or a promise the policy makes (end-to-end encryption, the
password never reaching the server, deleting an account and its backups) comes with a saraos PR
that updates the policy, following the rule in saraos's `CLAUDE.md`
("개인정보를 다루는 방식이 바뀌면 약관·방침도 같은 PR에서 고친다").

**Always tell the user before and after changing the policy or terms** (owner decided
2026-12-12): before, what will change and why; after, the PR link and the changed sentences.
Don't edit those files before telling the user.

## Checks

```sh
cargo test --workspace --locked
cargo clippy --workspace --all-targets --locked -- -D warnings
cargo fmt --all --check
```

CI runs these on stable Rust. Releases go through the "Release" button only
(`.github/workflows/release.yml`); don't change the version in a PR.
