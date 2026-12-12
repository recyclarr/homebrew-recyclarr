class Recyclarr < Formula
  desc "CLI tool to sync TRaSH Guides to Sonarr/Radarr"
  homepage "https://github.com/recyclarr/recyclarr"
  version "9.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-osx-arm64.tar.xz"
      sha256 "19b632ad7b3435009c28f557f5f963beb29978695785fe71c877de49855c0b01"
    end
    on_intel do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-osx-x64.tar.xz"
      sha256 "6046c6e6be7cf06e13a71a64a8fc1c70e502439443535a85c208ac5f39f7d096"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-linux-arm64.tar.xz"
      sha256 "50b40ed98f4bc69d635a0f9a087b9db17404214071554cb9937066a53e755fe4"
    end
    on_intel do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-linux-x64.tar.xz"
      sha256 "4c9b1b5443f1e1555f527f8a336855cb4375d84becb700c417072ff4c48e6fa4"
    end
  end

  def install
    bin.install "recyclarr"
    bin.install "recyclarr-server" if version >= "9"
  end

  # v8 releases have no server binary
  if version >= "9"
    service do
      run opt_bin/"recyclarr-server"
      # Restart only after a failure; Homebrew maps `true` to systemd Restart=on-failure
      on_macos { keep_alive successful_exit: false }
      on_linux { keep_alive true }
      # The server writes its own log files; stderr keeps only crashes those files miss
      error_log_path var/"log/recyclarr.log"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recyclarr --version")
  end
end
