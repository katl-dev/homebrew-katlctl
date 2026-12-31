class StableAT202711 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2027.1.1"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2027.1.1/katlctl-2027.1.1-linux-amd64"
    sha256 "6a4f26bd41b0a60a9b7d59a1393707806605e3d9912398760053adc0ec9c206b"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2027.1.1/katlctl-2027.1.1-darwin-arm64"
    sha256 "c7e9fe32b919f6606b2bcad0076401addb8c62d79364ec215ce23ca3a9eda03b"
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
