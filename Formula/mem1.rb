# The workflow mem1.yml changes `version` and the digests after each release of mem1.
class Mem1 < Formula
  desc "Long-term memory for you and your coding agents, with the m1 command"
  homepage "https://github.com/gustavofsantos/mem1"
  version "0.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustavofsantos/mem1/releases/download/v#{version}/mem1-#{version}-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # darwin-arm64
    end
    on_intel do
      url "https://github.com/gustavofsantos/mem1/releases/download/v#{version}/mem1-#{version}-darwin-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # darwin-amd64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gustavofsantos/mem1/releases/download/v#{version}/mem1-#{version}-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # linux-arm64
    end
    on_intel do
      url "https://github.com/gustavofsantos/mem1/releases/download/v#{version}/mem1-#{version}-linux-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # linux-amd64
    end
  end

  head do
    url "https://github.com/gustavofsantos/mem1.git", branch: "main"
    depends_on "go" => :build
  end

  def install
    if build.head?
      ENV["CGO_ENABLED"] = "0"
      system "go", "build", *std_go_args(output: bin/"m1", ldflags: "-s -w"), "./cmd/m1"
    else
      bin.install "m1"
      prefix.install "THIRD_PARTY_LICENSES"
    end
  end

  def caveats
    <<~EOS
      To show Claude Code the guide in every session, see "For agents" in:
        https://github.com/gustavofsantos/mem1#for-agents
    EOS
  end

  test do
    assert_equal "m1 #{version}", shell_output("#{bin}/m1 --version").strip unless build.head?
    # The pages of the guide do not start the daemon.
    assert_match "m1 add - save a memory", shell_output("#{bin}/m1 guide add")
  end
end
