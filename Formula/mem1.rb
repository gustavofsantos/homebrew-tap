# The workflow mem1.yml changes `version` and the digests after each release of mem1.
class Mem1 < Formula
  desc "Long-term memory for you and your coding agents, with the m1 command"
  homepage "https://github.com/gustavofsantos/mem1"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/gustavofsantos/mem1/releases/download/v#{version}/mem1-#{version}-darwin-arm64.tar.gz"
      sha256 "733c2b9f7c4c6b72c6be3197a97b85607e4d725974a2d7b1047dd2893316d6f1" # darwin-arm64
    end
    on_intel do
      url "https://github.com/gustavofsantos/mem1/releases/download/v#{version}/mem1-#{version}-darwin-amd64.tar.gz"
      sha256 "4daa9faa5c3e18dfc5d579bae808d0ff7d976ac6f420a3f72474e3ccc2b8a3fd" # darwin-amd64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gustavofsantos/mem1/releases/download/v#{version}/mem1-#{version}-linux-arm64.tar.gz"
      sha256 "93764bf888061737f8eb7ef9f9088731d9697a14e1fb795bc7132d946bfc025d" # linux-arm64
    end
    on_intel do
      url "https://github.com/gustavofsantos/mem1/releases/download/v#{version}/mem1-#{version}-linux-amd64.tar.gz"
      sha256 "5af711de97ffdd3b099ba193e800cfd6e38097f665be084ee7345b5fcf9e6452" # linux-amd64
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
