class Wavedev < Formula
  include Language::Python::Virtualenv

  desc "File-based, daemonless orchestrator for parallel agent chats"
  homepage "https://github.com/GiGGioSo/wavedev"
  url "https://files.pythonhosted.org/packages/89/eb/dc8b1b222bda76e8b1355ee7735ebbe71b354d63033e730edb003e3bcffb/wavedev-1.3.0.tar.gz"
  sha256 "ad9a0754ed57481dc620d4dad1bbbd9e11f0e6e91c9e4f2582b43be9a9a3b572"
  license "Apache-2.0"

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
