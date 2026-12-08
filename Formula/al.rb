# Written by the release workflow of aurelion-solutions/cli; edits here are
# overwritten by the next release.
class Al < Formula
  desc "Aurelion command line"
  homepage "https://github.com/aurelion-solutions/cli"
  url "https://github.com/aurelion-solutions/cli/releases/download/v0.11.0/al-0.11.0-macos-arm64.tar.gz"
  sha256 "9213cabc8a360a8330f287837bdbe57be26356b71402185d9af6972254d5c552"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"al"
  end

  test do
    assert_match "auth", shell_output("#{bin}/al --help")
  end
end
