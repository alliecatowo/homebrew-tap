# Contributing to homebrew-tap

Thanks for your interest in homebrew-tap! Contributions of all sizes are welcome.

## Before you start

- **Open an issue first** for anything bigger than a small fix, so we can agree on the approach before you put in the work.
- **Keep pull requests small and focused.** One change per PR is much easier to review.
- **Use [Conventional Commits](https://www.conventionalcommits.org/)** for commit messages and PR titles, e.g. `fix: handle empty input` or `feat: add export command`.
- **Be kind.** This project follows the [Code of Conduct](CODE_OF_CONDUCT.md).
- **Security issues:** please don't open a public issue. See [SECURITY.md](SECURITY.md).

## How formulae and casks are updated

- **Projects with a release job** (glassy, puml, patchrun, shoal, lumen, git-why, ticket-master, and alliecode via GoReleaser): don't edit their files here by hand. The project's release workflow renders the formula or cask with the new version and checksums and pushes it to `main` of this repo. Fix problems in the source repo's release workflow instead.
- **Everything else** (gh-stories, daggler, rssd): after the project publishes a release, bump `url` and `sha256` in `Formula/<name>.rb` by hand in a PR.
- **New formula or cask:** open an issue first. The project needs a tagged release with downloadable artifacts.

## Development

You need [Homebrew](https://brew.sh). CI (`.github/workflows/ci.yml`) runs on PRs that touch `Formula/`, `Casks/` or the workflow itself. To run the same checks locally, tap your checkout and use:

```sh
brew tap alliecatowo/tap "$PWD"   # tap your local checkout
brew style --except-cops FormulaAudit/InstallSteps alliecatowo/tap/<name>
brew audit --strict --except=style --formula alliecatowo/tap/<name>
brew install alliecatowo/tap/<name> && brew test alliecatowo/tap/<name>
brew style --cask alliecatowo/tap/<name>                    # casks
brew audit --strict --except=style --cask alliecatowo/tap/<name>
```

CI also installs every formula on Ubuntu and macOS (and every cask on macOS) and runs its binary.

## License

By contributing, you agree that your contributions will be licensed under the MIT License, the same licence as the project (see [LICENSE](LICENSE)).
