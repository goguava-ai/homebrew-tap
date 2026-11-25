class Guava < Formula
  desc "Command-line interface for managing Guava agents and deployments"
  homepage "https://goguava.ai"
  version "0.54.0"

  on_macos do
    on_intel do
      url "https://storage.googleapis.com/gridspace-guava-cli/cli/0.54.0/guava-darwin-x86_64"
      sha256 "a3eced9d2059e7be0c94b5d242a5609861b9e28e9960cc7e31c5ea82e67fb394"
    end
    on_arm do
      url "https://storage.googleapis.com/gridspace-guava-cli/cli/0.54.0/guava-darwin-aarch64"
      sha256 "976727a39f5d72ace021121dfac3eb5428e4a63f288b6e093a167c785956647b"
    end
  end

  def install
    binary_name = Hardware::CPU.arm? ? "guava-darwin-aarch64" : "guava-darwin-x86_64"
    bin.install binary_name => "guava"
    (bin / "guava.install.json").write <<~JSON
      {
        "distribution": "homebrew",
        "self_update": false
      }
    JSON
  end

  def caveats
    <<~EOS
      #{Tty.green}Next steps:#{Tty.reset}
        • Run #{Tty.green}guava login#{Tty.reset} to get started.
    EOS
  end

  test do
    system bin/"guava", "--version"
  end
end
