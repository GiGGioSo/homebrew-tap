class Wavedev < Formula
  include Language::Python::Virtualenv

  desc "File-based CLI for parallel AI coding agent chats around one shared plan"
  homepage "https://wavedev.art"
  url "https://files.pythonhosted.org/packages/7f/fc/e8436dbae412c3817cb1902ac26c200e15e8a2bd3cc7dd382e1991389d5a/wavedev-0.4.0.tar.gz"
  sha256 "3c34ef657e202f7370e7e33507704bafe7ce299fa722c350000e2091f734708b"
  license "Apache-2.0"
  version_scheme 1

  depends_on "python@3.13"

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/76/b8/c0b780928e2fb1c87e9e375818c6f121da2398b071012d1747be300b83f4/pyyaml-6.0.4.tar.gz"
    sha256 "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
  end

  def install
    ENV["PYYAML_FORCE_LIBYAML"] = "0"
    virtualenv_install_with_resources
  end

  def caveats
    "Run `wavedev init` to install bundled skills, configure harnesses, and check prerequisites."
  end

  test do
    assert_equal "wavedev #{version}", shell_output("#{bin}/wavedev --version").strip
    system "#{bin}/wavedev", "--help"
  end
end
