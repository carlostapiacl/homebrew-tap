cask "keyreeve" do
  version "0.1.0-alpha.2"
  sha256 "7fdcf6bac018cfc42b2e55112c9264cf4cd84ce9e81a808164feabe2555d5a98"

  url "https://github.com/carlostapiacl/keyreeve/releases/download/v#{version}/Keyreeve-#{version}-macos.zip"
  name "Keyreeve"
  desc "Key vault that agents use without seeing the keys"
  homepage "https://carlostapiacl.github.io/keyreeve/"

  depends_on macos: :sonoma

  app "Keyreeve.app"
  binary "#{appdir}/Keyreeve.app/Contents/MacOS/keyreeve-vault", target: "keyreeve"

  # No zap: ~/.keyreeve holds the sealed vault, and only its owner decides to delete it.

  caveats <<~EOS
    Keyreeve is not signed with an Apple Developer ID yet, so the first time macOS
    says it cannot check it. Open it once from:
      System Settings > Privacy & Security > Open Anyway
    On macOS 14 you can also right-click Keyreeve in Applications and choose Open.

    Then press "Bring in your keys". Agents connect with:
      claude mcp add --scope user keyreeve -- keyreeve mcp
  EOS
end
