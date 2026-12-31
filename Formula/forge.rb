class Forge < Formula
  desc "Statically typed functional language with an interpreter and a native compiler"
  homepage "https://forgepl.netlify.app/"
  url "https://github.com/LambdaAK/Forge/releases/download/v0.4.0/forge-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "ca59e5438df5a61040e6a37fe6772c2a42032e42c61a7f95342bdd2f464e844b"
  license "MIT"

  depends_on arch: :arm64
  depends_on "bdw-gc"
  depends_on :macos

  conflicts_with "foundry", because: "both install a `forge` command"

  def install
    bin.install "bin/forge", "bin/forge_ide"
    pkgshare.install "examples"
  end

  test do
    (testpath/"sum.forge").write "let () = println (sum [1, 2, 3])"
    assert_equal "6\n", shell_output("#{bin}/forge run sum.forge")
    system bin/"forge", "build", "sum.forge"
    assert_equal "6\n", shell_output("./sum")
  end
end
