class Gitbar < Formula
  desc "Follow GitHub pull requests and branches from the menu bar"
  homepage "https://github.com/paultursuru/gitbar"
  url "https://github.com/paultursuru/gitbar/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "18b46adf71b7e43a0308d87d505a0f335089206e3caeb136846c2b927aa7da47"
  license "MIT"
  head "https://github.com/paultursuru/gitbar.git", branch: "main"

  depends_on "gh"
  depends_on :macos
  depends_on "ruby"

  def install
    libexec.install Dir["*"]
    (bin/"gitbar").write_env_script libexec/"bin/gitbar",
      PATH: "#{formula_opt_bin("ruby")}:#{formula_opt_bin("gh")}:$PATH"
  end

  def caveats
    <<~EOS
      GitBar needs xbar:
        brew install --cask xbar
      Then add the plugin to xbar:
        gitbar install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gitbar version")
  end
end
