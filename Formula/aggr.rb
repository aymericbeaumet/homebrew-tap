class Aggr < Formula
  desc "Git-native feed reader: aggr.toml in, static site out"
  homepage "https://github.com/aymericbeaumet/aggr"
  version "3.1.0"
  license "MIT"
  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/aymericbeaumet/aggr/releases/download/v3.1.0/aggr-darwin-arm64.tar.gz"
      sha256 "6ff4e986b432e3a856faab77d377dea9f0db6ae44acd8f3d34d5955c72fdb10e"
    end
    on_intel do
      url "https://github.com/aymericbeaumet/aggr/releases/download/v3.1.0/aggr-darwin-amd64.tar.gz"
      sha256 "e112554e993a81971dd72b5360e8b05252052e8befe6a57e4c997a8829e70115"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aymericbeaumet/aggr/releases/download/v3.1.0/aggr-linux-arm64.tar.gz"
      sha256 "c2b8a2bae3eeab94b515c3325b910ae2bdb8ddac1859c7deea0e71a249fec5ec"
    end
    on_intel do
      url "https://github.com/aymericbeaumet/aggr/releases/download/v3.1.0/aggr-linux-amd64.tar.gz"
      sha256 "c5dadae3ff1ff05b7107c5fb2d86c638a00ad233f1364295ec440f9ad92c2749"
    end
  end

  def install
    bin.install "aggr"
    pkgshare.install "THIRD_PARTY_NOTICES"
  end

  test do
    assert_match "aggr #{version}", shell_output("#{bin}/aggr --version")
    assert_match "--no-watch", shell_output("#{bin}/aggr dev --help")
    system "#{bin}/aggr", "init"
    assert_path_exists testpath/"aggr.toml"
  end
end
