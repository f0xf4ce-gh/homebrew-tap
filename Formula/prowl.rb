class Prowl < Formula
  include Language::Python::Virtualenv

  desc "Code reviewer that stays quiet until it can prove a bug"
  homepage "https://github.com/f0xf4ce-gh/prowl"
  url "https://github.com/f0xf4ce-gh/prowl/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "0f0dd7636a6daba897dd1893a24ed97f9a75f5980e27ec741300b6af762cc3df"
  license "MIT"

  depends_on "gh"
  depends_on "python@3.14"

  on_linux do
    depends_on "bubblewrap"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prowl --version")
  end
end
