# M-Pineapple Homebrew Tap

Prebuilt universal macOS binaries (`arm64` and `x86_64`) for M-Pineapple Swift MCP servers. No Xcode or Swift toolchain required.

## Quick start

```bash
brew tap m-pineapple/tap
```

If your Homebrew version prompts for tap trust, trust either the specific formula you want or the whole tap:

```bash
brew trust --formula m-pineapple/tap/dev-project-coordinator
# or trust all formulae in this tap:
brew trust m-pineapple/tap
```

Then install any server:

```bash
brew install m-pineapple/tap/dev-project-coordinator
brew install m-pineapple/tap/crypto-analysis-mcp
brew install m-pineapple/tap/warp-command-runner
brew install m-pineapple/tap/seashell
brew install m-pineapple/tap/textedit-mcp
```

## Available formulae

| Formula | Binaries installed | Version | Repository |
|---|---|---:|---|
| `dev-project-coordinator` | `project-coordinator`, `dpc` | `2.0.2` | [M-Pineapple/Dev-Project-Coordinator](https://github.com/M-Pineapple/Dev-Project-Coordinator) |
| `crypto-analysis-mcp` | `CryptoAnalysisMCP` | `1.3.3` | [M-Pineapple/CryptoAnalysisMCP](https://github.com/M-Pineapple/CryptoAnalysisMCP) |
| `warp-command-runner` | `warp-command-runner`, `warp-command-runner-config` | `8.0.5` | [M-Pineapple/warp-command-runner](https://github.com/M-Pineapple/warp-command-runner) |
| `seashell` | `seashell`, `seashell-config` | `2.2.6` | [M-Pineapple/seashell](https://github.com/M-Pineapple/seashell) |
| `textedit-mcp` | `textedit-mcp` | `1.0.2` | [M-Pineapple/TextEdit-MCP](https://github.com/M-Pineapple/TextEdit-MCP) |

## Support this project

If these tools save you time, consider supporting open-source development:

<a href="https://www.buymeacoffee.com/mpineapple" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me A Coffee" style="height: 60px !important;width: 217px !important;" ></a>

## Licence

MIT. See [LICENSE](LICENSE). Provided "as is", without warranty or support obligation.
