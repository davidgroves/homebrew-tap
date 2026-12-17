# homebrew-tap

Homebrew tap for [`dwg-dnssec-signer`](https://github.com/davidgroves/dwg-dnssec-signer).

## Install (Apple Silicon)

```bash
brew install davidgroves/tap/dwg-dnssec-signer
```

Installs `dwg-dnssec-signer`, `dwg-dnssec-signer-inline`, and
`dwg-dnssec-parent-agent` from the macOS aarch64 GitHub Release tarball.

The formula is rewritten automatically on each product Release by
[`homebrew-tap.yml`](https://github.com/davidgroves/dwg-dnssec-signer/blob/main/.github/workflows/homebrew-tap.yml)
in the product repository. Do not hand-edit `sha256` / `version` here unless
CI is broken — re-run that workflow instead.

## anon-zonefile

```bash
brew install davidgroves/tap/anon-zonefile
```

Formula bumped by [`anon-zonefile` `homebrew-tap.yml`](https://github.com/davidgroves/anon-zonefile/blob/main/.github/workflows/homebrew-tap.yml).
