class StableAT2026121 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2026.12.1"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2026.12.1/katlctl-2026.12.1-linux-amd64"
    sha256 "b7783ddb62ce11895869c74395117455a5a7d0dc811554e2172155ffaa833422"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2026.12.1/katlctl-2026.12.1-darwin-arm64"
    sha256 "c54962fb1d725555299431bab6275c193c8eae21843bd0ca88b084b39c340eb3"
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
