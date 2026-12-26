class Diffowl < Formula
  desc "Local AI code review CLI"
  homepage "https://github.com/gutierrezje/diffowl"
  url "https://registry.npmjs.org/diffowl/-/diffowl-0.7.0.tgz"
  sha256 "6d66c01712e8f68ca3d916775b48603579365eaf66c45fbc59913963954913f1"
  license "MIT"

  bottle do
    root_url "https://github.com/gutierrezje/homebrew-tap/releases/download/diffowl-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6b06ae50326920ddeafa03271fd4fdf7068f0d4bb9a384574955a7e0dc5dac69"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4eff23bf97b607ddd5d7fd904f7b00527cf5666fede600f1210ac64f5267acb7"
  end

  depends_on "node"

  # OpenCode reviews need lsof, which macOS already includes.
  on_linux do
    depends_on "lsof"
  end

  allow_network_access! :build

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/diffowl --version")

    # Listing findings creates the database, which exercises the bundle and node:sqlite.
    system "git", "init"
    assert_match "No unresolved findings.", shell_output("#{bin}/diffowl findings list")
    assert_path_exists testpath/".diffowl/state.db"
  end
end
