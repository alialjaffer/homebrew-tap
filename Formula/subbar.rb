class Subbar < Formula
  desc "Menu bar calendar for subscriptions and AI plan limits"
  homepage "https://github.com/alialjaffer/subBar"
  url "https://github.com/alialjaffer/subBar/archive/refs/tags/v0.4.3.tar.gz"
  sha256 "9c7d6efdbcfd57a1f3920a9f00f2ac8781a3636edcd451b4b66fcff57158716f"
  license all_of: ["MIT-0", "OFL-1.1"]
  head "https://github.com/alialjaffer/subBar.git", branch: "main"

  depends_on macos: :sonoma

  def install
    # SwiftPM cannot start its own sandbox inside the Homebrew sandbox
    inreplace "scripts/swiftpm.sh", 'exec swift "$command"', 'exec swift "$command" --disable-sandbox'
    system "./scripts/build-app.sh"
    prefix.install "build/subBar.app"
  end

  def caveats
    <<~EOS
      To add subBar to your Applications folder and open it:
        ln -sfn #{opt_prefix}/subBar.app /Applications/subBar.app
        open /Applications/subBar.app

      If /Applications/subBar.app is already there from `make install`, quit
      subBar and move that copy to the Trash first. Your data is kept.
    EOS
  end

  test do
    app = prefix/"subBar.app"
    system "/usr/bin/codesign", "--verify", "--strict", "--deep", app
    plist = app/"Contents/Info.plist"
    assert_equal version.to_s, shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw #{plist}").strip
  end
end
