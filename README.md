# Offline Mac Tools Homebrew Tap

Official Homebrew tap for [Offline Mac Tools](https://offlinemactools.com): native, 100% offline macOS apps and open-source utilities with zero cloud uploads and zero subscriptions.

## Quick Install

```bash
brew tap offlinemactools/tap
```

### Free & Open-Source Mac Utilities (MIT)

**OfflineCopy** (100% offline menu-bar app to copy text from screen or images and search local clipboard history, with zero Accessibility, zero Input Monitoring, and zero network connections):

```bash
brew install --cask offlinemactools/tap/offlinecopy
```

Learn more: [offlinemactools.com/offlinecopy](https://offlinemactools.com/offlinecopy/) | [github.com/offlinemactools/offlinecopy](https://github.com/offlinemactools/offlinecopy)

**MailCage** (Read-only Apple Mail sandbox for AI coding agents on macOS, MIT):

```bash
brew install offlinemactools/tap/mailcage
mailcage-install          # Quick Install (no sudo)
# or: sudo mailcage-install --lock   # Tamper-proof root:wheel install
mailcage doctor
```

Learn more: [offlinemactools.com/mailcage](https://offlinemactools.com/mailcage/) | [github.com/offlinemactools/mailcage](https://github.com/offlinemactools/mailcage)

### Flagship Native Apple Silicon Mac Apps (macOS 14.0+)

Every flagship app is Apple Developer ID Signed & Notarized, runs 100% offline in Airplane Mode, and includes a free local trial before a single one-time lifetime unlock.

**OfflinePhotos** (Search Mac photo folders & external drives by face, pet, or text offline):

```bash
brew install --cask offlinemactools/tap/offlinephotos
```

**OfflineStatements** (Turn bank statements, credit card PDFs & receipts into verified Excel, CSV, QuickBooks & tax PDFs offline):

```bash
brew install --cask offlinemactools/tap/offlinestatements
```

## Browser Security Tool

Inspect `.eml` files, SPF/DKIM/DMARC headers, hidden HTML / Unicode Tag prompt injections, and local PII redaction directly in your browser (zero uploads, works in Airplane Mode):
[offlinemactools.com/tools](https://offlinemactools.com/tools/)

## License

Tap definitions are licensed under the [MIT License](LICENSE). Individual commercial Mac apps are subject to their respective software licenses.
