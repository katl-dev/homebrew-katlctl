class StableAT2026119 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2026.11.9"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2026.11.9/katlctl-2026.11.9-linux-amd64"
    sha256 "e0dc7650ebb095b635dd4152a63babeca0bb8ba56ff5657e0465d8d5dfa2149a"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2026.11.9/katlctl-2026.11.9-darwin-arm64"
    sha256 "fe23b25ba037e892b62d1d2a0f35a06c2ecf5a1d51edc72c5573209edce171fb"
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
