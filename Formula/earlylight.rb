# Generated from the v0.7.1 release's checksums.txt.
class Earlylight < Formula
  desc "Detect emerging vulnerabilities in hosts, container images and repositories"
  homepage "https://github.com/DefectDojo/earlylight"
  version "0.7.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/DefectDojo/earlylight/releases/download/v0.7.1/earlylight_v0.7.1_darwin_arm64"
      sha256 "6540273f4d1241c2fa29215640e0caeed3eaa47170a9c61d266cc036f1f393d3"
    end
    on_intel do
      url "https://github.com/DefectDojo/earlylight/releases/download/v0.7.1/earlylight_v0.7.1_darwin_amd64"
      sha256 "d04a5bfe25b5912fb9c1b57e58a6a587e55683cc8364204d4b993ac600873fbb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/DefectDojo/earlylight/releases/download/v0.7.1/earlylight_v0.7.1_linux_arm64"
      sha256 "d66a1b123d457b625ce84ed166739d34856a13578adb139bd84440ca3750bcc9"
    end
    on_intel do
      url "https://github.com/DefectDojo/earlylight/releases/download/v0.7.1/earlylight_v0.7.1_linux_amd64"
      sha256 "be0a35f5b6877ca00ad63949ed2a5fc2e847c8f2751f5e13a0bb96fb6810b7dc"
    end
  end

  def install
    bin.install Dir["earlylight_*"].first => "earlylight"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/earlylight version")
    assert_match "php2shell", shell_output("#{bin}/earlylight detectors")
  end
end
