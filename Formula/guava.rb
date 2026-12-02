class Guava < Formula
  desc "Command-line interface for managing Guava agents and deployments"
  homepage "https://goguava.ai"
  version "0.55.0"

  on_macos do
    on_intel do
      url "https://downloads.goguava.ai/cli/0.55.0/guava-darwin-x86_64"
      sha256 "dbe28abf12ed6959f59f896183833306067f4c17565608a3b672c5ca8ae2f19e"
    end
    on_arm do
      url "https://downloads.goguava.ai/cli/0.55.0/guava-darwin-aarch64"
      sha256 "c06267141b7148227e438fd73c196d290df97927c9f8e56eb36130665bfebc7e"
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
