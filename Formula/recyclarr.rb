class Recyclarr < Formula
  desc "CLI tool to sync TRaSH Guides to Sonarr/Radarr"
  homepage "https://github.com/recyclarr/recyclarr"
  version "9.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-osx-arm64.tar.xz"
      sha256 "18a88888c9ee4064d7a0f7c8a272298f95f99a1a67b32fedb4265675f9d428c1"
    end
    on_intel do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-osx-x64.tar.xz"
      sha256 "ad82fdd659fae035dee36fcb0bbc18ed0be1b3582d44629b804f69fdcffd64f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-linux-arm64.tar.xz"
      sha256 "e3528dd52c029bc6d9d7dd8974e04156b288fbb1d9923238c315c67761dd89b4"
    end
    on_intel do
      url "https://github.com/recyclarr/recyclarr/releases/download/v#{version}/recyclarr-linux-x64.tar.xz"
      sha256 "1a585442909a55e48a6afa16f59a332e3b3f11e385aa64451e61170fe34cba28"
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
