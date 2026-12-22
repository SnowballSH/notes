# Agent instructions

notes is the source of [notes.snowballsh.com](https://notes.snowballsh.com):
academic lecture notes, as a static SvelteKit site styled with Foundation UI.
Hosting is documented in [`README.md`](README.md).

## Commands

| Command                                       | What                                                                                                                   |
| --------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `bun install`                                 | Install dependencies                                                                                                   |
| `bun run dev`                                 | Dev server on :5173                                                                                                    |
| `bun run check`                               | Typecheck the Svelte and TypeScript sources                                                                            |
| `bun run lint`                                | Check formatting and lint with Biome                                                                                   |
| `bun run format`                              | Format and apply safe lint fixes                                                                                       |
| `bun run test`                                | Run the unit tests with Vitest                                                                                         |
| `bun run test:e2e`                            | Build the site and check it in Chromium and Firefox with Playwright                                                    |
| `bun run build`                               | Static production build to `build/`                                                                                    |
| `bun run new:note <course> <slug> <title...>` | Create `notes/<course>/<slug>.typ` as a draft from a template; add `--new-course` for a course that does not exist yet |
| `bun run new:widget <name>`                   | Create a widget in `src/lib/widgets/<name>/`; see [`docs/widgets.md`](docs/widgets.md)                                 |
| `scripts/smoke-image.sh IMAGE [ENGINE]`       | Smoke-test a built container image                                                                                     |

Notes are Typst files under `notes/`, compiled to HTML at build time by the
`typst` CLI, which must be on `PATH` at the version pinned in
`src/lib/server/typst/cli.ts`. [`docs/writing-notes.md`](docs/writing-notes.md)
is the guide for writing them, and [`docs/notes-system.md`](docs/notes-system.md)
describes the pipeline.

Bun is the only package manager and JavaScript runtime here. `packageManager` in
`package.json` pins its version for local work and CI, and `Containerfile` names
the same version. `bunfig.toml` makes `bun run` use Bun for tools whose shebang
asks for Node.js. `bun.lock` is the only lockfile. The unit tests are
`bun run test` (Vitest), not `bun test`.

Before every commit: `bun run check && bun run lint && bun run test && bun run build`.

## Code and Technology Guidelines

- Prefer well-known libraries over lesser-known Github repos for dependencies.
- Prefer well-maintained open-source projects
- Code should be self-documenting. That is, you should not need to, and you should not, write comments explaining your code. Only do so for very non-trivial logic for certain lines. Any complicated overall design choice or logic should be documented in a markdown file instead.
- Prefer the latest version of all technologies (frameworks, languages, etc.).
- Use modern language features and practices.
- Format, lint, and test your code.
- Use good software engineering patterns, including OOP, abstractions, strict typing and contracts, write & review contracts/interfaces before implementation, concise functional programming whenever needed.
- Avoid "hacky" one-time fixes and write long-term solutions instead.
- Separate files into directories in meaningful ways. Separate logic into helper functions in meaningful ways. Use concise but meaningful variable and function names.
