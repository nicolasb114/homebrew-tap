class PdStatusWall < Formula
  desc "Status video wall for PagerDuty Business Services"
  homepage "https://github.com/nicolasb114/pd-status-wall"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nicolasb114/pd-status-wall/releases/download/v#{version}/pd-status-wall-macos-apple-silicon.tar.gz"
      sha256 "19841bbe5faa5d3b0126ed8bed6d758945824bb681e69151013660b8cf1b1b58"
    end
    on_intel do
      url "https://github.com/nicolasb114/pd-status-wall/releases/download/v#{version}/pd-status-wall-macos-intel.tar.gz"
      sha256 "a1fba06a02d3142b138f4d67114f14b429bacbeffd6d5ededffa105df98e5d1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nicolasb114/pd-status-wall/releases/download/v#{version}/pd-status-wall-linux-arm64.tar.gz"
      sha256 "de7317e1fcce6a409494a86fd21dd5f8d3b8a647efbe415ac2287899fb8d8b8e"
    end
    on_intel do
      url "https://github.com/nicolasb114/pd-status-wall/releases/download/v#{version}/pd-status-wall-linux-x86-64.tar.gz"
      sha256 "fb9cc5f5ba9a3dec7f694dffacc221aef6b0ada007a7cc35cb5104306979c0d7"
    end
  end

  def install
    bin.install "pd-status-wall"
  end

  def caveats
    <<~EOS
      Start the video wall with:
        pd-status-wall

      It listens on http://localhost:8080 by default; the admin panel is at
      /admin. On first run it prints a generated admin password once - copy
      it before it scrolls away.

      Config and uploads are written to ./data in the working directory.
      Set DATA_DIR to put them somewhere stable, e.g.
        DATA_DIR="$HOME/.pd-status-wall" pd-status-wall
    EOS
  end

  test do
    assert_match "pd-status-wall", shell_output("#{bin}/pd-status-wall --version")
  end
end
