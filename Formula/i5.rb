# The workflow i5.yml changes `version` and the digests after each release of i5.
class I5 < Formula
  desc "Small issue tracker for the terminal, shared by you and your coding agents"
  homepage "https://github.com/gustavofsantos/issues"
  version "0.1.0"
  license "Apache-2.0"

  head do
    url "https://github.com/gustavofsantos/issues.git", branch: "main"
    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/gustavofsantos/issues/releases/download/v#{version}/i5-#{version}-darwin-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # darwin-arm64
    end
    on_intel do
      url "https://github.com/gustavofsantos/issues/releases/download/v#{version}/i5-#{version}-darwin-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # darwin-amd64
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gustavofsantos/issues/releases/download/v#{version}/i5-#{version}-linux-arm64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # linux-arm64
    end
    on_intel do
      url "https://github.com/gustavofsantos/issues/releases/download/v#{version}/i5-#{version}-linux-amd64.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000" # linux-amd64
    end
  end

  def install
    if build.head?
      ENV["CGO_ENABLED"] = "0"
      system "go", "build", *std_go_args(output: bin/"i5", ldflags: "-s -w"), "./cmd/i5"
    else
      bin.install "i5"
      prefix.install "THIRD_PARTY_LICENSES"
    end
  end

  def caveats
    <<~EOS
      To show Claude Code the guide in every session, see "Agents" in:
        https://github.com/gustavofsantos/issues#agents
    EOS
  end

  test do
    assert_equal "i5 #{version}", shell_output("#{bin}/i5 --version").strip unless build.head?
    # A project is a git repository.
    ENV["ISSUES_DIR"] = testpath/"data"
    system "git", "init", "--quiet", "project"
    cd "project" do
      assert_equal "1", pipe_output("#{bin}/i5 add", "Try i5", 0).strip
      assert_match "Try i5", shell_output("#{bin}/i5 list")
    end
  ensure
    log = testpath/"data/daemon.log"
    Process.kill "TERM", log.read[/started pid=(\d+)/, 1].to_i if log.exist?
  end
end
