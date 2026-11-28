class StableAT2026118 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2026.11.8"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2026.11.8/katlctl-2026.11.8-linux-amd64"
    sha256 "92ba68a69221b95802aa8b9a67dff2ddb2d913294fbc319051334100fcffabe6"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2026.11.8/katlctl-2026.11.8-darwin-arm64"
    sha256 "1a71acd64634b443a5bb9098097c9d37d12cebde7075db2fd3e3fb362a99f0d3"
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
