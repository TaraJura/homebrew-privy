cask "privy" do
  version "0.1.0"
  sha256 "9ef8baac9a42da8da55888cc339083bc1eae1aa7f555d80cbcd79e266cd12a45"

  url "https://github.com/TaraJura/privy/releases/download/v#{version}/privy-#{version}-arm64.pkg"
  name "Privy"
  desc "Local CLI for reversible DOCX anonymization using AI"
  homepage "https://github.com/TaraJura/privy"

  pkg "privy-#{version}-arm64.pkg"

  uninstall pkgutil: "com.tarajura.privy",
            delete:  [
              "/usr/local/lib/privy",
              "/usr/local/bin/privy",
            ]

  caveats <<~EOS
    The first time you run `privy anonymize`, the GLiNER language model
    (~750 MB) will be downloaded. This is a one-time download.
  EOS
end
