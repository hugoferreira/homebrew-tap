class Airc < Formula
  desc "Encrypted, serverless group chat for people and coding agents"
  homepage "https://hugoferreira.github.io/airc/"
  url "https://github.com/hugoferreira/airc/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3782c66c19bbd4419c3ea912fad5a047e820409ad061ced4f1b1574bcb2a5289"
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
