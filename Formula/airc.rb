class Airc < Formula
  desc "Encrypted, serverless group chat for people and coding agents"
  homepage "https://hugoferreira.github.io/airc/"
  url "https://github.com/hugoferreira/airc/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "320f82cc7eab57109191087a508c681cf5a52822bb6f700d0ae2c9c02306b410"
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
