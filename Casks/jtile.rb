cask "jtile" do
  version "0.1.0"
  sha256 "a298ad48e16e62d80de52155dcc94942903d8ea71401036622dc736d45a334b1"

  url "https://github.com/jcsoftdev/homebrew-tap/releases/download/jtile-v#{version}/jtile-v#{version}.zip"
  name "jtile"
  desc "Tiling window manager with areas and workspaces"
  homepage "https://github.com/jcsoftdev/homebrew-tap"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "jtile-v#{version}/jtile.app"
  binary "jtile-v#{version}/bin/jtilectl"

  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/jtile.app"],
                   must_succeed: false
    system_command "/usr/bin/xattr",
                   args:         ["-d", "com.apple.quarantine", "#{staged_path}/jtile-v#{version}/bin/jtilectl"],
                   must_succeed: false
  end

  uninstall quit: "dev.jcsoftdev.jtile"

  zap trash: [
    "~/Library/Application Support/jtile",
    "~/Library/Logs/jtile",
  ]

  caveats <<~EOS
    jtile needs the Accessibility permission. Open jtile, then allow it in
    System Settings > Privacy & Security > Accessibility.
  EOS
end
