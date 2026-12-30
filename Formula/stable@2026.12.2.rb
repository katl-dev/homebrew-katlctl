class StableAT2026122 < Formula
  desc "Workstation CLI for KatlOS"
  homepage "https://github.com/katl-dev/katl"
  version "2026.12.2"
  license "MIT"
  conflicts_with "katl-dev/katlctl/stable", "katl-dev/katlctl/beta", because: "both install katlctl"

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/katl-dev/katl/releases/download/v2026.12.2/katlctl-2026.12.2-linux-amd64"
    sha256 "d1b486d45bc51bd1fc3135cd9228c9a3abb09225a45d0b214a8f66f8caad8d5e"
  end

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/katl-dev/katl/releases/download/v2026.12.2/katlctl-2026.12.2-darwin-arm64"
    sha256 "88bb87879ebfc353063714d8b5723da6b191d59bdf4a5685234947c9cea54108"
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
