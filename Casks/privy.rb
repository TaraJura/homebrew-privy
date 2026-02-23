cask "privy" do
  version "0.2.3"
  sha256 "ac44289602a069912e4acb6b3ea30645d009ac6406e21e9785e802f193372ebe"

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
