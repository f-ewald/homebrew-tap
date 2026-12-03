class DfViz < Formula
  desc "Interactive terminal disk usage visualizer (df -h + treemap + list) built with OpenTUI"
  homepage "https://github.com/f-ewald/df-viz"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/f-ewald/df-viz/releases/download/v0.1.0/df-viz-v0.1.0-darwin-arm64.tar.gz"
      sha256 "c248e7d551c881b69e31c49b46b1bf4975866cee68cb1e4baa3984f8d01ae81c"
    end

    on_intel do
      url "https://github.com/f-ewald/df-viz/releases/download/v0.1.0/df-viz-v0.1.0-darwin-x64.tar.gz"
      sha256 "e6de5e64aebb7faa71512bdcfc7dae251ea8ce4aeeb999db8c1b43b3ec67e3b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/f-ewald/df-viz/releases/download/v0.1.0/df-viz-v0.1.0-linux-arm64.tar.gz"
      sha256 "5605b8f98b4d4f259cc883b2b03f7feac3a63b868a0505bd9a3df0684db690c1"
    end

    on_intel do
      url "https://github.com/f-ewald/df-viz/releases/download/v0.1.0/df-viz-v0.1.0-linux-x64.tar.gz"
      sha256 "4b9c21d0b2ded569f44defba2a7b2ef4cce9238603f1dd0b40dadd8166446374"
    end
  end

  def install
    bin.install "df-viz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/df-viz --version")
  end
end
