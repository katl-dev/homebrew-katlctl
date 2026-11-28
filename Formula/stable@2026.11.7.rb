class StableAT2026117 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2026.11.7"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2026.11.7/katlctl-2026.11.7-linux-amd64"
    sha256 "effe59b7609702e984d5e49a27fbb79f36f2ca9b8c354638a4879ee3f95fc3cb"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2026.11.7/katlctl-2026.11.7-darwin-arm64"
    sha256 "ce99d0389551f4d4b2da67399bc916156f6860813078cf16c055df9c38b871c3"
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
