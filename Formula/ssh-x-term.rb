class SshXTerm < Formula
  desc "Manage SSH sessions, SFTP transfers and tunnels in the terminal"
  homepage "https://github.com/eugeniofciuvasile/ssh-x-term"
  version "3.3.0"
  license "MIT"

  base = "https://github.com/eugeniofciuvasile/ssh-x-term/releases/download"
  on_macos do
    if Hardware::CPU.arm?
      url "#{base}/v3.3.0/ssh-x-term-darwin-arm64"
      sha256 "6e0fe91b1b7a292ee4d6a0bdf6fd1d435015399be0ca8c8db9dcec33dbb9d2f2"
    else
      url "#{base}/v3.3.0/ssh-x-term-darwin-amd64"
      sha256 "8edd563197a297c800f677b63c469f2777a6e2e9072b4a9c63f4a12ced2484b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "#{base}/v3.3.0/ssh-x-term-linux-arm64"
      sha256 "e972ca8c34c23c4bffc0987ed35df2c41c49d4e031f96d02c88ae697c0e2896e"
    else
      url "#{base}/v3.3.0/ssh-x-term-linux-amd64"
      sha256 "385b43c0e24b25635d80640b241c283b90c6950eba23c61c0996cbc863429968"
    end
  end

  def install
    bin.install Dir["ssh-x-term-*"].first => "sxt"
  end

  test do
    assert_match "ssh-x-term version v#{version}", shell_output("#{bin}/sxt --version")
  end
end
