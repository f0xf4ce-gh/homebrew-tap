class Prowl < Formula
  include Language::Python::Virtualenv

  desc "Code reviewer that stays quiet until it can prove a bug"
  homepage "https://github.com/f0xf4ce-gh/prowl"
  url "https://github.com/f0xf4ce-gh/prowl/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "096cae15dab7da8141da404eb97cccd18dc90f98f83bbc22254e5baf1c75ccd5"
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
