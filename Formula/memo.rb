class Memo < Formula
  desc "Apple Reminders TUI, CLI, MCP server, and local HTTP API"
  homepage "https://github.com/luizribeiro/memo"
  url "https://github.com/luizribeiro/memo/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "606cce4142f21dfeefce5fa8fdad971f244d38d6b39975c16a920dd755a96206"
  license "MIT"
  head "https://github.com/luizribeiro/memo.git", branch: "main"

  depends_on "rust" => :build
  # EventKit's full-access Reminders API arrived in macOS 14.
  depends_on macos: :sonoma

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/memo")
    generate_completions_from_executable(bin/"memo", "completions")
    pkgshare.install "examples/io.github.luizribeiro.memo.plist"
  end

  test do
    assert_match "memo #{version}", shell_output("#{bin}/memo --version")
    assert_path_exists pkgshare/"io.github.luizribeiro.memo.plist"
  end
end
