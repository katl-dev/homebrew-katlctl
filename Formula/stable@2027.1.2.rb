class StableAT202712 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2027.1.2"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2027.1.2/katlctl-2027.1.2-linux-amd64"
    sha256 "07b7a5b78d8c41a3b115249609bafe64c75276c71b307b9a4801e6175bcd8001"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2027.1.2/katlctl-2027.1.2-darwin-arm64"
    sha256 "48b15c551a851a6f9edec2928d6ef7897adddb0b4448c858ed40556743bafcc1"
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
