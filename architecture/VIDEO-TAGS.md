# Architecture repos — video tags

The three staged repos are **public**, so their branches keep the names they were pushed
with. Renaming a pushed branch breaks every clone, bookmark and link that already exists.
The course convention ([README](../README.md#git-conventions)) reaches them through **tags** instead —
tags are additive, so nothing that exists today stops working.

Target tag shape, one per video:

```
m10-v<V>-end
```

Module 10 because that is where the architecture arc lives in Frontend Mastery — lesson 3
of Frontend System Design, *Scaling the codebase — modular monolith, monorepos,
micro-frontends and their real cost*.

## Blocked on one thing

Module 10's lesson map exists now, and it gives the whole arc one lesson: lesson 3. One `v`
number cannot end thirty branches, so the tag shape needs a decision first — sub-videos of
lesson 3, or a single `m10-v3-end` on each repo's final branch. The branch → section
mapping below is ready; fill the **video** column and run the script at the bottom.

The section numbers are not invented here — they are the ones already on the deck's slides
(`01 · Foundations`, `03 · Stage 1 · …`, `04 · Stage 2 · …`, `05 · Stage 3 · …`).

## Proposed mapping

Every branch below is an end state of something on screen. The **video** column is blank on
purpose.

### `frontend-architecture-monolith` — deck section 03, Stage 1

| Branch | Ends | Video |
|---|---|---|
| `v1` | the starting app, before any of it | |
| `2-years-later` | the big ball of mud — what growth did to it | |
| `modularity-1-customers` | first module extracted: customers | |
| `modularity-2-all` | every subdomain moved into `src/modules/*` | |
| `modularity-3-eslint-rules` | boundaries enforced by lint | |
| `modular` | organisation done, encapsulation not yet | |
| `modular-boundary-1` | first boundary exercise, solved | |
| `modular-boundary-2` | second boundary exercise, solved | |
| `modular-monolith` | the finished modular monolith — the branch the deck tells students to check out | |
| `modular-monolith-boundary-1` | boundary exercise on the modular monolith | |
| `modular-monolith-boundary-2` | second boundary exercise on it | |
| `monorepo-1` | the hand-off: first move toward the monorepo repo | |

### `frontend-architecture-monorepo` — deck section 04, Stage 2

| Branch | Ends | Video |
|---|---|---|
| `v1` | tooling in place, still one package | |
| `single-package` | the monolith as a single workspace package | |
| `shared-package` | code shared through a package instead of a folder | |
| `full-monorepo` | twelve packages, apps and libs split | |
| `turborepo-setup-1` · `-2` · `-3` | the Turborepo setup, step by step | |
| `turborepo` | one build across the whole graph | |

### `frontend-architecture-micro-frontends` — deck section 05, Stage 3

| Branch | Ends | Video |
|---|---|---|
| `v1` · `vite-base` | the base the split starts from | |
| `single-mfe` | one micro-frontend, extracted | |
| `diy` | the DIY route-based split | |
| `diy-vertical-1` · `-2` | the shell as a proxy, in two steps | |
| `module-federation-1` | Module Federation, host and remote | |
| `module-federation-2` · `-2.5` · `-2.6` | shared state, counter example, atoms | |
| `module-federation-3` | the finished federated app | |

`commerceos-frontend-architecture`, `frontend-architecture-c4` and
`frontend-architecture-slides` carry only `main` — nothing to tag until they get videos of
their own.

## Applying the tags

Fill the video column above, then write one `branch video` pair per line into a mapping file
and run:

```sh
architecture/tag-videos.sh <path-to>/frontend-architecture-monolith mapping.txt
```

`tag-videos.sh` creates an annotated tag on each named branch's tip and pushes it. It is
idempotent — an existing tag pointing at the same commit is left alone, and one pointing
somewhere else is reported rather than moved, because a tag a student has already checked
out must never change meaning.
