cask "tokenfootprint" do
  version "0.2.0"
  sha256 "f6a122b9b7c102a78373828bb97372f1ba693a06819f9a2055da1914dc996569"

  url "https://github.com/Guldem/TokenFootprintBar/releases/download/v#{version}/TokenFootprint-macos.zip"
  name "TokenFootprint"
  desc "Menu bar estimate of the energy, CO2 and water use of AI coding tools"
  homepage "https://github.com/Guldem/TokenFootprintBar"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "TokenFootprint.app"

  uninstall quit: "dev.tokenfootprint.tokenfootprint"

  zap trash: "~/Library/Application Support/TokenFootprint"

  caveats <<~EOS
    TokenFootprint is not notarized by Apple, so macOS blocks it the first time.
    Allow it in System Settings → Privacy & Security → Open Anyway, or run:
      xattr -dr com.apple.quarantine "#{appdir}/TokenFootprint.app"
  EOS
end
