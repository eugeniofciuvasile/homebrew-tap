class SshXTerm < Formula
  desc "Manage SSH sessions, SFTP transfers and tunnels in the terminal"
  homepage "https://github.com/eugeniofciuvasile/ssh-x-term"
  version "3.0.0"
  license "MIT"

  base = "https://github.com/eugeniofciuvasile/ssh-x-term/releases/download"
  on_macos do
    if Hardware::CPU.arm?
      url "#{base}/v3.0.0/ssh-x-term-darwin-arm64"
      sha256 "a0b83a88ac190fb9ab8a6e81dcecb1cd5bd909dd2596b8608b8d108d3dc83927"
    else
      url "#{base}/v3.0.0/ssh-x-term-darwin-amd64"
      sha256 "0a2ca265c10ca1d6117f661254ebbe36ca93b688af83f44972b932e479eb584f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "#{base}/v3.0.0/ssh-x-term-linux-arm64"
      sha256 "0187f04d9ffd1e159ab241d721fdf587024c76d45c04f9e324de128436f87d54"
    else
      url "#{base}/v3.0.0/ssh-x-term-linux-amd64"
      sha256 "3b8a0c3fb1b74f9488558d7caf43ab8258678f0bcaa6bb07081bad6b98c182dc"
    end
  end

  def install
    bin.install Dir["ssh-x-term-*"].first => "sxt"
  end

  test do
    assert_match "ssh-x-term version v#{version}", shell_output("#{bin}/sxt --version")
  end
end
