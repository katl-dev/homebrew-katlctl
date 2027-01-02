class StableAT202713 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2027.1.3"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2027.1.3/katlctl-2027.1.3-linux-amd64"
    sha256 "d87270e301122dc8ce626534694d5507834ccf507fa6b55100050b4ef8344290"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2027.1.3/katlctl-2027.1.3-darwin-arm64"
    sha256 "55175d4787ee4615722da27f583fa01862fd2cad9c7c40ce5d3774678765abae"
  end

  def install
    bin.install Dir["katlctl-*"].fetch(0) => "katlctl"
    chmod 0755, bin/"katlctl"
    generate_completions_from_executable(bin/"katlctl", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/katlctl version")
  end
end
