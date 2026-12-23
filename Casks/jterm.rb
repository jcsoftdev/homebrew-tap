cask "jterm" do
  version "0.1.0"
  sha256 "9e59de528d80b1bc8446e59121a794f179271294095175658e6c168b78725b25"

  url "https://github.com/jcsoftdev/homebrew-tap/releases/download/jterm-v#{version}/jterm-#{version}-arm64.zip",
      verified: "github.com/jcsoftdev/homebrew-tap/"
  name "jterm"
  desc "Terminal for working with coding agents"
  homepage "https://jterm.jcsoftdev.com/"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "jterm.app"
  binary "#{appdir}/jterm.app/Contents/MacOS/jt"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/jterm.app"], must_succeed: false
    run "{{appdir}}/jterm.app/Contents/MacOS/term-daemon",
        args:         ["upgrade", "--program", "{{appdir}}/jterm.app/Contents/MacOS/term-daemon"],
        must_succeed: false
  end

  uninstall quit: "local.term.app"

  zap trash: [
    "~/.config/term",
    "~/Library/Application Support/term",
  ]

  caveats <<~EOS
    jterm is not notarized by Apple: this cask removes the quarantine mark so it opens.
    An upgrade keeps your open terminals; open jterm again to see them.
  EOS
end
