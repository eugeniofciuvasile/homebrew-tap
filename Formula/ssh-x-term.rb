class SshXTerm < Formula
  desc "Manage SSH sessions, SFTP transfers and tunnels in the terminal"
  homepage "https://github.com/eugeniofciuvasile/ssh-x-term"
  version "3.1.1"
  license "MIT"

  base = "https://github.com/eugeniofciuvasile/ssh-x-term/releases/download"
  on_macos do
    if Hardware::CPU.arm?
      url "#{base}/v3.1.1/ssh-x-term-darwin-arm64"
      sha256 "6d026dca88ce8dcb4b45388f0b835638d6d808c517299133c82bebddee2c6cba"
    else
      url "#{base}/v3.1.1/ssh-x-term-darwin-amd64"
      sha256 "6114630c263f68383fba63746cfddc2a5398f9517af27c1fc721e7d461fa5476"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "#{base}/v3.1.1/ssh-x-term-linux-arm64"
      sha256 "a06be680a9de7cec2e45b4a4085206d1db4a43884b2b6e3412dd727bc3f8a6d4"
    else
      url "#{base}/v3.1.1/ssh-x-term-linux-amd64"
      sha256 "6ca128e3a124a663442103e2b97f71c0842aefe77f70dd30ed71e991f6e26c88"
    end
  end

  def install
    bin.install Dir["ssh-x-term-*"].first => "sxt"
  end

  test do
    assert_match "ssh-x-term version v#{version}", shell_output("#{bin}/sxt --version")
  end
end
