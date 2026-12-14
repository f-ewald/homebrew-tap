class DfViz < Formula
  desc "Interactive terminal disk usage visualizer (df -h + treemap + list) built with OpenTUI"
  homepage "https://github.com/f-ewald/df-viz"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/f-ewald/df-viz/releases/download/v0.2.0/df-viz-v0.2.0-darwin-arm64.tar.gz"
      sha256 "acfa5ee3c7209ffec4f371a103924a5d20d566990f9b1a34725135f44f1ee5c6"
    end

    on_intel do
      url "https://github.com/f-ewald/df-viz/releases/download/v0.2.0/df-viz-v0.2.0-darwin-x64.tar.gz"
      sha256 "5e7c52901747d14b44e95c9d754af29900347042fd10fd42086665b00fc18334"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/f-ewald/df-viz/releases/download/v0.2.0/df-viz-v0.2.0-linux-arm64.tar.gz"
      sha256 "ee796705ca8da83305a7f616cce13ff699093f62989bef39c7dc423e9df98ca5"
    end

    on_intel do
      url "https://github.com/f-ewald/df-viz/releases/download/v0.2.0/df-viz-v0.2.0-linux-x64.tar.gz"
      sha256 "45b3b2e52ca673c0acfc550bc8c4981524c6795ab37c02219411d599ed41d44f"
    end
  end

  def install
    bin.install "df-viz"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/df-viz --version")
  end
end
