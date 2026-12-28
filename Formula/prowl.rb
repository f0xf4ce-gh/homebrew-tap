class Prowl < Formula
  include Language::Python::Virtualenv

  desc "Code reviewer that stays quiet until it can prove a bug"
  homepage "https://github.com/f0xf4ce-gh/prowl"
  url "https://github.com/f0xf4ce-gh/prowl/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "1b09eb08902e474f3e55d7e1f2a34b55ba407044c87036fd31a95867ab9f6c7f"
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
