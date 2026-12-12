# Morgan.app is not signed, so the formula builds it on your Mac instead of downloading it.
# Until the first release with tools/install-from-source.sh is tagged, install with --HEAD.
# Each release adds or moves the stable source here:
#   url "https://github.com/gustavofsantos/morgan.git", tag: "vX.Y.Z", revision: "<full commit sha>"
class Morgan < Formula
  desc "Boards of notes for you and your AI agents"
  homepage "https://github.com/gustavofsantos/morgan"
  head "https://github.com/gustavofsantos/morgan.git", branch: "develop"

  depends_on "rust" => :build

  on_macos do
    depends_on "node" => :build
    depends_on "pnpm" => :build
  end

  def install
    # macOS: prefix/Morgan.app and bin/morgan (the `morgan` inside the app). Linux: bin/morgan.
    system "sh", "tools/install-from-source.sh", prefix
  end

  def caveats
    text = <<~EOS
      Connect an agent:
        claude mcp add --scope user morgan -- morgan mcp
    EOS
    on_macos do
      text = <<~EOS + text
        Morgan.app is in #{opt_prefix}. To open it from Finder, Launchpad or the Dock:
          ln -sfn #{opt_prefix}/Morgan.app /Applications/Morgan.app
      EOS
    end
    on_linux do
      text = <<~EOS + text
        This installs `morgan` (daemon and MCP). The app comes from the .deb or .rpm of a release.
      EOS
    end
    text
  end

  test do
    assert_match(/^morgan \d+\.\d+\.\d+$/, shell_output("#{bin}/morgan --version").strip)
    on_macos do
      assert_path_exists prefix/"Morgan.app/Contents/MacOS/morgan-app"
    end
  end
end
