class Forge < Formula
  desc "Statically typed functional language with an interpreter and a native compiler"
  homepage "https://forgepl.netlify.app/"
  url "https://github.com/LambdaAK/Forge/releases/download/v0.3.0/forge-macos-arm64.tar.gz"
  version "0.3.0"
  sha256 "25ee9d5a731a3fa60b3d9ac759ed4d1f9de83dce7a84b7fad59835c6a0eeb38b"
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
