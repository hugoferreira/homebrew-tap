class Airc < Formula
  desc "Encrypted, serverless group chat for people and coding agents"
  homepage "https://hugoferreira.github.io/airc/"
  url "https://github.com/hugoferreira/airc/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "1aae8ad6db2df95db464c2a86ec4d5fd5da717b14c296de0a381572b2c4645e3"
  license "MIT"
  head "https://github.com/hugoferreira/airc.git", branch: "master"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/cli")
    generate_completions_from_executable(bin/"airc", "completions")
    (man1/"airc.1").write Utils.safe_popen_read(bin/"airc", "man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/airc --version")
    assert_match "airc", shell_output("#{bin}/airc --help")
  end
end
