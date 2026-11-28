class Knfg < Formula
  desc "Manage kubeconfigs as named stores and switch between them"
  homepage "https://github.com/alialjaffer/knfg"
  url "https://github.com/alialjaffer/knfg/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "2c3ac7e92c09cce1e6eafe3cd888df3d0e1b814a3ac6b1c7f9bbeda7ee317bec"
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
