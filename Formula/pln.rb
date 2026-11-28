class Pln < Formula
  desc "Vim-like terminal viewer for delimited files"
  homepage "https://github.com/gustavofsantos/pln"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustavofsantos/pln/releases/download/v0.1.0/pln-0.1.0-macos-aarch64.tar.gz"
      sha256 "b01a9284f4ab094bc4991ca7676148d191f6a94d2c55f433cf1cd4a253c312aa"
    end
  end

  on_macos do
    on_intel do
      url "https://github.com/gustavofsantos/pln/releases/download/v0.1.0/pln-0.1.0-macos-x86_64.tar.gz"
      sha256 "8a0268eaaf596ffbbb30fff08283e8e0120c1c36188b0e8a89848994253a9b78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gustavofsantos/pln/releases/download/v0.1.0/pln-0.1.0-linux-aarch64.tar.gz"
      sha256 "fe234d04f8d59985cca899414bd23254c02fd213cc4f5e284fd5f10e790ebd97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gustavofsantos/pln/releases/download/v0.1.0/pln-0.1.0-linux-x86_64.tar.gz"
      sha256 "17085e524445d1f82ca92e185d051b54e9f40cdc2603293089fc583cdea936c8"
    end
  end

  def install
    bin.install "pln"
  end

  test do
    assert_equal "pln #{version}", shell_output("#{bin}/pln --version").strip
  end
end
