class BashAvpres < Formula
  desc "Bash scripts for audiovisual preservation"
  homepage "https://reto.ch/Bash_AVpres/"
  url "https://reto.ch/releases/bash-avpres-2026-12-01.tar.gz"
  sha256 "806bdf5b08b200a75a0f2bf69c1e0a8ff5bd53079dd2f7c52b844dbfa50e1b4a"
  license "BSD-3-Clause"

  depends_on "bash"
  depends_on "coreutils"
  depends_on "xxhash"

  def install
    bin.install Dir["bin/*"]
    man1.install Dir["man/*"]
  end

  def caveats
    if OS.linux?
      <<~EOS
        If you wish to use the CRC32 algorithm, you may need to install a CRC32 tool,
        because some Linux distributions do not include it:
          sudo apt install libarchive-zip-perl
      EOS
    end
  end

  test do
    assert_path_exists bin/"bash_avpres"
  end
end
