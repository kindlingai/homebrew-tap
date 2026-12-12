# frozen_string_literal: true

class Kindling < Formula
  desc "CLI and local inference host daemon for tesserax"
  homepage "https://kindlingai.dev"
  version "0.3.5"
  license any_of: ["MIT", "Apache-2.0"]

  # Release automation updates version and sha256 digests when a stable v* tag is published.
  on_macos do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-darwin-arm64.tar.gz"
      sha256 "50d3d074ad26ae9af429593fc0638162c1c9482059b37ad5688a92ef6034ab8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-arm64.tar.gz"
      sha256 "5731dade4c6a03627246e4be83b59a7919dc589b59457e914c394cbfbd9204d4"
    end

    on_intel do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-x64.tar.gz"
      sha256 "7cead0ffed3733556357c6bc3b38c9f6c37d08d4a6e2273f56dce9fea1f68d0b"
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
