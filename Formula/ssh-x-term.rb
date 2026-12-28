class SshXTerm < Formula
  desc "Manage SSH sessions, SFTP transfers and tunnels in the terminal"
  homepage "https://github.com/eugeniofciuvasile/ssh-x-term"
  version "3.2.0"
  license "MIT"

  base = "https://github.com/eugeniofciuvasile/ssh-x-term/releases/download"
  on_macos do
    if Hardware::CPU.arm?
      url "#{base}/v3.2.0/ssh-x-term-darwin-arm64"
      sha256 "907b0acf12d204d54ab562fadd875dd8fcd9ce10c853de481cb30653e87f8a28"
    else
      url "#{base}/v3.2.0/ssh-x-term-darwin-amd64"
      sha256 "59532079f089094823aa8627b2515c26d3610dbb806f63ff21d5fdb890787245"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "#{base}/v3.2.0/ssh-x-term-linux-arm64"
      sha256 "9d2ddf87b79689931c6e3ce4a4e75e9b7f4ac041e7ab8f3a35e37b3873819a5e"
    else
      url "#{base}/v3.2.0/ssh-x-term-linux-amd64"
      sha256 "0103504e9820df77f5a0187dcb5dc561a369679738fb29b82ebda60d01c31b98"
    end
  end

  def install
    bin.install Dir["ssh-x-term-*"].first => "sxt"
  end

  test do
    assert_match "ssh-x-term version v#{version}", shell_output("#{bin}/sxt --version")
  end
end
