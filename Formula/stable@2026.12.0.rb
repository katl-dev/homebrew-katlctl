class StableAT2026120 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2026.12.0"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2026.12.0/katlctl-2026.12.0-linux-amd64"
    sha256 "52002aca9501c1d3fda4a374a40166c2d9506f80f475be9eb81551a246977ea8"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2026.12.0/katlctl-2026.12.0-darwin-arm64"
    sha256 "3c430dc2f827632816681da418c0e6d3291e4f5256ba1a0e23cdbb42f1ea572e"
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
