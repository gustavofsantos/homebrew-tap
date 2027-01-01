# mem1 has no release yet, so this formula only builds the branch: `brew install --HEAD`.
class Mem1 < Formula
  desc "Long-term memory for you and your coding agents, with the m1 command"
  homepage "https://github.com/gustavofsantos/mem1"
  head "https://github.com/gustavofsantos/mem1.git", branch: "main"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    system "go", "build", *std_go_args(output: bin/"m1", ldflags: "-s -w"), "./cmd/m1"
  end

  def caveats
    <<~EOS
      To show Claude Code the guide in every session, see "For agents" in:
        https://github.com/gustavofsantos/mem1#for-agents
    EOS
  end

  test do
    # The pages of the guide do not start the daemon.
    assert_match "m1 add - save a memory", shell_output("#{bin}/m1 guide add")
  end
end
