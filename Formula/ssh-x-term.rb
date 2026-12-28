class SshXTerm < Formula
  desc "Manage SSH sessions, SFTP transfers and tunnels in the terminal"
  homepage "https://github.com/eugeniofciuvasile/ssh-x-term"
  version "3.1.0"
  license "MIT"

  base = "https://github.com/eugeniofciuvasile/ssh-x-term/releases/download"
  on_macos do
    if Hardware::CPU.arm?
      url "#{base}/v3.1.0/ssh-x-term-darwin-arm64"
      sha256 "e5f7ca72ffdbc33a465302950b794c73f418f486dc3d3f6f919a4ac54c4f6441"
    else
      url "#{base}/v3.1.0/ssh-x-term-darwin-amd64"
      sha256 "6e0e7e052c4aec0d2e2e511aece25ddd03809a9a4d45935e9b0344ad1f8b0fc4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "#{base}/v3.1.0/ssh-x-term-linux-arm64"
      sha256 "37e07286a2ed8a57ae37e40b7288e05e3bb0676e1b7741a90551657b954e8910"
    else
      url "#{base}/v3.1.0/ssh-x-term-linux-amd64"
      sha256 "588ab7cd1ee3071610708c9284319c3dd6002f111a641dc8d382693d76f75f20"
    end
  end

  def install
    bin.install Dir["ssh-x-term-*"].first => "sxt"
  end

  test do
    assert_match "ssh-x-term version v#{version}", shell_output("#{bin}/sxt --version")
  end
end
