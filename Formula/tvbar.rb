class Tvbar < Formula
  desc "Menu bar remote with keyboard and mouse control for LG webOS TVs"
  homepage "https://github.com/alialjaffer/tvBar"
  url "https://github.com/alialjaffer/tvBar/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "d2a3da7450f7adec1cf76c9fa05b90a15fc28758ee563a3a167ad1147061042f"
  head "https://github.com/alialjaffer/tvBar.git", branch: "main"

  depends_on macos: :sonoma

  def install
    # SwiftPM cannot start its own sandbox inside the Homebrew sandbox
    inreplace "scripts/swiftpm.sh", 'exec swift "$command"', 'exec swift "$command" --disable-sandbox'
    system "./scripts/build-app.sh"
    prefix.install "build/tvBar.app"
  end

  def caveats
    <<~EOS
      To add tvBar to your Applications folder and open it:
        ln -sfn #{opt_prefix}/tvBar.app /Applications/tvBar.app
        open /Applications/tvBar.app

      If /Applications/tvBar.app is already there from `make install`, quit
      tvBar and move that copy to the Trash first.
    EOS
  end

  test do
    app = prefix/"tvBar.app"
    system "/usr/bin/codesign", "--verify", "--strict", "--deep", app
    plist = app/"Contents/Info.plist"
    assert_equal version.to_s, shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw #{plist}").strip
  end
end
