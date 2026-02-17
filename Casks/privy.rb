cask "privy" do
  version "0.2.1"
  sha256 "e5816dc93fcbb9d28dd87b6f9cb0ca91cc7e078a913067f5451dd46469e16425"

  url "https://github.com/TaraJura/privy/releases/download/v#{version}/privy-#{version}-arm64.pkg"
  name "Privy"
  desc "Local drag-and-drop DOCX anonymization using AI"
  homepage "https://github.com/TaraJura/privy"

  pkg "privy-#{version}-arm64.pkg"

  uninstall pkgutil: "com.tarajura.privy",
            delete:  [
              "/usr/local/lib/privy",
              "/usr/local/bin/privy",
              "/Applications/Privy.app",
            ]

  caveats <<~EOS
    Privy is available in your Applications folder and from the terminal.
    The first time you anonymize a document, the GLiNER language model
    (~750 MB) will be downloaded automatically.
  EOS
end
