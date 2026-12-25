class Mailcage < Formula
  desc "Read-only Apple Mail sandbox CLI for AI agents on macOS"
  homepage "https://offlinemactools.com/mailcage/"
  url "https://github.com/offlinemactools/mailcage/releases/download/v1.3.1/mailcage-1.3.1.tar.gz"
  sha256 "30726066877636abe23963c3cbebf59057c564003b7a2d03f8cea66e2f807db9"
  license "MIT"

  depends_on :macos

  def install
    libexec.install Dir["*"]

    (bin/"mailcage-install").write <<~SH
      #!/usr/bin/env bash
      exec "#{libexec}/scripts/install.sh" "$@"
    SH

    (bin/"mailcage-uninstall").write <<~SH
      #!/usr/bin/env bash
      exec "#{libexec}/scripts/uninstall.sh" "$@"
    SH
  end

  def caveats
    <<~EOS
      To compile and install the isolated MailCageHelper.app bridge and mailcage CLIs
      (requires Apple Command Line Tools):

        Quick Install (no sudo, default):
          mailcage-install

        Locked Install (tamper-proof root:wheel for unattended agents):
          sudo mailcage-install --lock

      Then approve MailCageHelper once, allowlist a domain, and verify:
        mailcage mailboxes
        mailcage-admin allow-to support@example.com
        mailcage doctor

      To uninstall the helper bridge later:
        mailcage-uninstall
    EOS
  end

  test do
    assert_match "Quick Install", shell_output("#{bin}/mailcage-install --help")
  end
end
