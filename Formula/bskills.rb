class Bskills < Formula
  desc "Install and manage skills for coding agents"
  homepage "https://github.com/luxass/bskills"
  version "0.1.0"
  license "MIT"

  on_macos do
    url "#{homepage}/releases/download/v#{version}/bskills-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "c26eb1c2c4c221925b89cdab4a16a4849ed1d26419087e654b2824df8d3c2a8b" # sha-update-id: bskills-aarch64-apple-darwin

    depends_on arch: :arm64
  end

  on_linux do
    if Hardware::CPU.arm?
      url "#{homepage}/releases/download/v#{version}/bskills-#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c50f4b31054cf5cfde7ffd6f9a00ca9f30990b2b3939d9d3cd4622beccb02d90" # sha-update-id: bskills-aarch64-unknown-linux-gnu
    else
      url "#{homepage}/releases/download/v#{version}/bskills-#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4a7b8ca32b38d8cac87fccfd6bbfcc7f1047fba9ddf96439a7879954cc8100da" # sha-update-id: bskills-x86_64-unknown-linux-gnu
    end
  end

  def install
    bin.install "bskills"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/bskills --version").strip
    assert_match "Usage: bskills", shell_output("#{bin}/bskills --help")
  end
end
