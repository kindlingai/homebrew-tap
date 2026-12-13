# frozen_string_literal: true

class Kindling < Formula
  desc "CLI and local inference host daemon for tesserax"
  homepage "https://kindlingai.dev"
  version "0.4.6"
  license any_of: ["MIT", "Apache-2.0"]

  # Release automation updates version and sha256 digests when a stable v* tag is published.
  on_macos do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-darwin-arm64.tar.gz"
      sha256 "96b51d0e93a8c1d2d9c76d108b180d1de8eea4805807bad54006ebdd6267f3aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-arm64.tar.gz"
      sha256 "6a25cadc480c9b35490bcaf2d40a55e2942316d4094f1590cd1f00a5ed4d90e5"
    end

    on_intel do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-x64.tar.gz"
      sha256 "d21fe10730d230abcc97bd925bf09804182e7ebab98c8fa6ba1633dbb3455280"
    end
  end

  def install
    bin.install "kindling"
  end

  service do
    run [opt_bin/"kindling", "daemon", "run"]
    keep_alive true
    log_path var/"log/kindling.log"
    error_log_path var/"log/kindling.log"
  end

  test do
    system bin/"kindling", "--version"
  end
end
