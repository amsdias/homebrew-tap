class KeetPlayer < Formula
  desc "Low-CPU terminal audio player with visualizations, EQ and synced lyrics"
  homepage "https://github.com/amsdias/Keet"
  url "https://github.com/amsdias/Keet/archive/refs/tags/v2.5.1.tar.gz"
  sha256 "e9b5f85e9f635c060f2fccad1c5eff5ea2cd69efcf3e28320b4f6fb2933f32cb"
  license "AGPL-3.0-or-later"

  # macOS takes the release's own program, so nothing is built. Linux builds
  # the source above: the release's program looks for the system's libraries,
  # not Homebrew's.
  on_macos do
    on_arm do
      url "https://github.com/amsdias/Keet/releases/download/v2.5.1/keet-v2.5.1-macos-aarch64.tar.gz"
      sha256 "faf2e79d65d729a9f79148439b83300a054568927a3f02fba7b7570a1648fd1a"
    end
    on_intel do
      url "https://github.com/amsdias/Keet/releases/download/v2.5.1/keet-v2.5.1-macos-x86_64.tar.gz"
      sha256 "9f85e497e0c6e6e549ebc0ee988b9bf54df15e7167e437d7389a3b3aeac57ebd"
    end
  end

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "rust" => :build
    depends_on "alsa-lib"
    depends_on "dbus"
    depends_on "openssl@3"
  end

  def install
    if OS.mac?
      bin.install "keet"
    else
      system "cargo", "install", *std_cargo_args
    end
    prefix.install "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match "keet v#{version}", shell_output("#{bin}/keet --version")
  end
end
