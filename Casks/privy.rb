cask "privy" do
  version "0.2.0"
  sha256 "2dd0a1609024e4a62dd7f4ac0e42592df0e9911bb185e1e2324d845a0730ef0b"

  url "https://github.com/TaraJura/privy/releases/download/v#{version}/privy-#{version}-arm64.pkg"
  name "Privy"
  desc "Local drag-and-drop DOCX anonymization using AI"
  homepage "https://github.com/TaraJura/privy"

  pkg "privy-#{version}-arm64.pkg"

  uninstall pkgutil: "com.tarajura.privy",
            delete:  [
              "/usr/local/lib/privy",
              "/usr/local/bin/privy",
            ]

  caveats <<~EOS
    Run `privy` to open the GUI. The first time you anonymize a document,
    the GLiNER language model (~750 MB) will be downloaded automatically.
  EOS
end
