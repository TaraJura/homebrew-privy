cask "privy" do
  version "0.2.4"
  sha256 "d0e868215e225b6ef050f705e308684d0f3d2049a438ab4ece8b872e3cd4e2fb"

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
