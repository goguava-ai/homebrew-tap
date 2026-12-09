class Guava < Formula
  desc "Command-line interface for managing Guava agents and deployments"
  homepage "https://goguava.ai"
  version "0.56.0"

  on_macos do
    on_intel do
      url "https://downloads.goguava.ai/cli/0.56.0/guava-darwin-x86_64"
      sha256 "17a675644054a00be80f021061b66b5d758be5d47de2fd183674adeed3a8926d"
    end
    on_arm do
      url "https://downloads.goguava.ai/cli/0.56.0/guava-darwin-aarch64"
      sha256 "1144f8e74d64ba3a7ece2d0dc79bd815711b8d99ea59123fb95389a4c3038bcc"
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
