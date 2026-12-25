class Diffowl < Formula
  desc "Local AI code review CLI"
  homepage "https://github.com/gutierrezje/diffowl"
  url "https://registry.npmjs.org/diffowl/-/diffowl-0.7.0.tgz"
  sha256 "6d66c01712e8f68ca3d916775b48603579365eaf66c45fbc59913963954913f1"
  license "MIT"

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
