# Generated from the v0.7.0 release's checksums.txt.
class Earlylight < Formula
  desc "Detect emerging vulnerabilities in hosts, container images and repositories"
  homepage "https://github.com/DefectDojo/earlylight"
  version "0.7.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/DefectDojo/earlylight/releases/download/v0.7.0/earlylight_v0.7.0_darwin_arm64"
      sha256 "e28e4f07a2953f8ee383ebf1858e045cf3de0f57dfb3096e58729c027fea6c5c"
    end
    on_intel do
      url "https://github.com/DefectDojo/earlylight/releases/download/v0.7.0/earlylight_v0.7.0_darwin_amd64"
      sha256 "c279b0dac47301d31e53ac48bebdaeb8bfcb4cedb79e2b6db829b6081d3cfee9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/DefectDojo/earlylight/releases/download/v0.7.0/earlylight_v0.7.0_linux_arm64"
      sha256 "742cba0ae0c603725ec430370f7b0916eebcc1a7721490548f1fb78dde890dbe"
    end
    on_intel do
      url "https://github.com/DefectDojo/earlylight/releases/download/v0.7.0/earlylight_v0.7.0_linux_amd64"
      sha256 "724fcd8c925e67815063fd607999716d1781882f93e77af6c84817e4675f392f"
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
