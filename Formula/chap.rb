class Chap < Formula
  desc "Agent harness focused on security, privacy and extensibility"
  homepage "https://github.com/luizribeiro/chap-releases"
  url "https://github.com/luizribeiro/chap-releases/releases/download/v0.1.0/chap-0.1.0-aarch64-apple-darwin.tar.gz"
  sha256 "d0152f168a9a63cb75b12a1640ed1287c174ea620ed3f3ebd924bcd24e33d050"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/chap"
  end

  def caveats
    <<~EOS
      chap reads ~/.config/chap/chap.json. If you don't have one yet, start from
      the bundled example:
        mkdir -p ~/.config/chap
        sed "s|@CHAP_HOME@|#{opt_libexec}|g" #{opt_libexec}/share/chap/chap.json.in > ~/.config/chap/chap.json
      Then set your model provider in it: base_url, models and api_key_env.

      Approve each plugin before its first use:
        chap grants review <plugin>
        chap grants approve <plugin>
    EOS
  end

  test do
    assert_match "chap-cli #{version}", shell_output("#{bin}/chap --version")
  end
end
