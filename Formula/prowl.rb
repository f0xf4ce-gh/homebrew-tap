class Prowl < Formula
  include Language::Python::Virtualenv

  desc "Code reviewer that stays quiet until it can prove a bug"
  homepage "https://github.com/f0xf4ce-gh/prowl"
  url "https://github.com/f0xf4ce-gh/prowl/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "13b7fde0607161611eb328ad5b3c1399fe6e4ce019335e60589747526d1a6646"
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
