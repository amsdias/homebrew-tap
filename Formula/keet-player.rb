class KeetPlayer < Formula
  desc "Low-CPU terminal audio player with visualizations, EQ and synced lyrics"
  homepage "https://github.com/amsdias/Keet"
  url "https://github.com/amsdias/Keet/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "e4095f712562229c61b8c106e303c550400be817c46d52c8e3bba7ed2c66731a"
  license "AGPL-3.0-or-later"

  depends_on "rust" => :build

  on_linux do
    depends_on "pkgconf" => :build
    depends_on "alsa-lib"
    depends_on "dbus"
    depends_on "openssl@3"
  end

  def install
    system "cargo", "install", *std_cargo_args
    prefix.install "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match "keet v#{version}", shell_output("#{bin}/keet --version")
  end
end
