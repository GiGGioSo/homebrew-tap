class Wavedev < Formula
  include Language::Python::Virtualenv

  desc "File-based CLI for parallel AI coding agent chats around one shared plan"
  homepage "https://wavedev.art"
  url "https://files.pythonhosted.org/packages/81/6d/cf598ebb7b5f417d5de468bcea3fa99abcc059d7b372e2d99702052a5ee8/wavedev-0.4.1.tar.gz"
  sha256 "2fc5e61cf5729c9488f017cdd1930814d5c3b1aa5a8bee3889f62bce7a9e9400"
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
