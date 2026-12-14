class Wavedev < Formula
  include Language::Python::Virtualenv

  desc "File-based, daemonless orchestrator for parallel agent chats"
  homepage "https://github.com/GiGGioSo/wavedev"
  url "https://files.pythonhosted.org/packages/9c/43/aa3a17d5b09b5333d68189f27770121a84a73de3ae815c7cf4f7dbcc2a0e/wavedev-1.2.0.tar.gz"
  sha256 "620368ec681e639e30d9b519919767946c7f837af02d40b35e0cea637bef4dd1"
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
