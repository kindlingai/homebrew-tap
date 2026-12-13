# frozen_string_literal: true

class Kindling < Formula
  desc "CLI and local inference host daemon for tesserax"
  homepage "https://kindlingai.dev"
  version "0.4.4"
  license any_of: ["MIT", "Apache-2.0"]

  # Release automation updates version and sha256 digests when a stable v* tag is published.
  on_macos do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-darwin-arm64.tar.gz"
      sha256 "cb5b720f5ac20140add5c1c63a4e7372bc91b3e1496db5c17a7c389e3ab060fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-arm64.tar.gz"
      sha256 "53ae23922c5a27280413782621c29c4d6ad8fefbf2b71187fcba05439386a8ea"
    end

    on_intel do
      url "https://github.com/kindlingai/cli/releases/download/v#{version}/kindling-#{version}-linux-x64.tar.gz"
      sha256 "748fb12fceb6006130f06b943ac030cc2f0bc34d6162450192ea6573ccb391c9"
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
