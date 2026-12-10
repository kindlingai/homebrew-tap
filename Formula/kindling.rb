# frozen_string_literal: true

class Kindling < Formula
  desc "CLI and local inference host daemon for tesserax"
  homepage "https://kindlingai.dev"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  # Release automation updates version and sha256 digests when a stable v* tag is published.
  on_macos do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-darwin-arm64.tar.gz"
      sha256 "60ac166112e25d01dea0ff5de8497b04793db78638642574e35fbba7d56c4eff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-arm64.tar.gz"
      sha256 "4026aac8e8409bc3b19d447612dc4b629d8d7b548a6bd2915e89ffb3f85f2a8b"
    end

    on_intel do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-x64.tar.gz"
      sha256 "9a2626138838897cf485d0dff70fe7390f3a8abdb52aa7f6c9bf77daee2b5c5e"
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
