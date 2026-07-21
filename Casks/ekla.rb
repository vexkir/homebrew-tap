cask "ekla" do
  version "1.0.0"
  sha256 "2fba8f34b755a06bdcf20299b53e62a0c2580da0db483234bb6ac174220ffd64"

  url "https://ekla.ca/downloads/Ekla-macOS-#{version}.zip"
  name "Ekla"
  desc "Market research, personal finance, and media workspace"
  homepage "https://ekla.ca/"

  livecheck do
    url "https://ekla.ca/download"
    regex(/Download Ekla[\s._-]+v?(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :ventura

  app "Ekla.app"

  uninstall quit: "ca.ekla.desktop"

  zap trash: [
    "~/Library/Caches/ca.ekla.desktop",
    "~/Library/Saved Application State/ca.ekla.desktop.savedState",
    "~/Library/WebKit/ca.ekla.desktop",
  ]

  caveats <<~EOS
    Ekla is ad-hoc signed but is not yet Apple-notarized. On first launch,
    open Applications, Control-click Ekla, and choose Open.
  EOS
end
