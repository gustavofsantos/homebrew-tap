# Morgan Issues has no release yet, so this formula only builds the branch: `brew install --HEAD`.
# It runs the repository's own `make install` into the formula's folder, without signing with a
# developer identity: the app is built on your Mac.
class MorganIssues < Formula
  desc "Issues for you and your local agents, with the mi command"
  homepage "https://github.com/gustavofsantos/morgan"
  head "https://github.com/gustavofsantos/morgan.git", branch: "v4-develop"

  depends_on "rust" => :build
  depends_on :macos

  def install
    ENV["APP_DIR"] = prefix.to_s
    ENV["BIN_DIR"] = bin.to_s
    system "make", "install"
  end

  def caveats
    <<~EOS
      To open the app from Finder, Launchpad or the Dock:
        ln -sfn "#{opt_prefix}/Morgan Issues.app" "/Applications/Morgan Issues.app"
    EOS
  end

  test do
    assert_match "tasks", shell_output("MORGAN_ISSUES_HOME=#{testpath} #{bin}/mi board list")
    system "#{bin}/mi", "daemon", "stop"
  end
end
