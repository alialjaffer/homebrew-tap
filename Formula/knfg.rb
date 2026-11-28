class Knfg < Formula
  desc "Manage kubeconfigs as named stores and switch between them"
  homepage "https://github.com/alialjaffer/knfg"
  url "https://github.com/alialjaffer/knfg/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "9aef0db66829fbe5f31a5b60b4827011049a5868680cbe636a69cbab4be2db3b"
  license "MIT"
  head "https://github.com/alialjaffer/knfg.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = %W[-X main.version=#{version}]
    system "go", "build", *std_go_args(ldflags:), "."
    bash_completion.install "completions/knfg.bash" => "knfg"
    zsh_completion.install "completions/_knfg"
  end

  test do
    assert_match "knfg version #{version}", shell_output("#{bin}/knfg --version")

    ENV["KNFG_CONFIG_HOME"] = (testpath/"config").to_s
    system bin/"knfg", "init"
    assert_path_exists testpath/"config/knfg.yaml"
  end
end
