class Recyclarr < Formula
  desc "CLI tool to sync TRaSH Guides to Sonarr/Radarr"
  homepage "https://github.com/recyclarr/recyclarr"
  version "9.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-osx-arm64.tar.xz"
      sha256 "785f16ac6a2311dc5a7ec6518eedc08fc243e7fd9678311df29188dead4abd2e"
    end
    on_intel do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-osx-x64.tar.xz"
      sha256 "9fcaf359eac721ba7aca4466d72ad68ad8651ceed5ef4cdeb173588249934b8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-linux-arm64.tar.xz"
      sha256 "de4169a2d4ea247025bc4b64a7efb9f596e53a8669cafe4e07dacfd705b1423d"
    end
    on_intel do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-linux-x64.tar.xz"
      sha256 "e1bd8acb52d68d866ebb4c0dcc0d3c9daea6ecfb648a8b230d166dd4aa0e643e"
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
