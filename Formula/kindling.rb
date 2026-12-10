# frozen_string_literal: true

class Kindling < Formula
  desc "CLI and local inference host daemon for tesserax"
  homepage "https://kindlingai.dev"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  # Release automation updates version and sha256 digests when a stable v* tag is published.
  on_macos do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end

    on_intel do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-x64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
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
