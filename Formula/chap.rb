class Chap < Formula
  desc "Agent harness focused on security, privacy and extensibility"
  homepage "https://github.com/luizribeiro/chap-releases"
  url "https://github.com/luizribeiro/chap-releases/releases/download/v0.4.0/chap-0.4.0-aarch64-apple-darwin.tar.gz"
  sha256 "bbf082f0a642893a183e7f292777d5fe8f4cd630debbf8fbdbe3fdcd6cfdab39"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/chap"
  end

  def caveats
    <<~EOS
      Upgrading from 0.3? Keep your config and follow the migration guide.
      https://github.com/luizribeiro/chap-releases/releases/tag/v0.4.0

      For a fresh install, create the starter config if it is missing.
        config_dir="${XDG_CONFIG_HOME:-$HOME/.config}/chap"
        config="$config_dir/chap.json"
        if [ ! -e "$config" ] && [ ! -L "$config" ]; then
          mkdir -p "$config_dir" &&
            sed "s|@CHAP_HOME@|#{opt_libexec}|g" "#{opt_libexec}/share/chap/chap.json.in" > "$config"
        fi

      Set base_url in plugins.openai.settings. Replace example-model in both
      plugins.openai.settings.models and profiles.default.model, keeping the
      openai: prefix in the profile. Set api_key.from_env to the name of the
      exported key variable, or remove api_key for a server that needs no key.

      Run chap plugins check. Review the starter plugins' requests with
        chap plugins allow openai
        chap plugins allow workspace
      Run chap plugins check again, then start chap in your project directory.
    EOS
  end

  test do
    assert_match "chap-cli #{version}", shell_output("#{bin}/chap --version")
  end
end
