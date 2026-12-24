class Gitbar < Formula
  desc "Follow GitHub pull requests and branches from the menu bar"
  homepage "https://github.com/paultursuru/gitbar"
  url "https://github.com/paultursuru/gitbar/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "b918beb60c4c6f31701fe555383a18c83908cf2ca43b6403d0496943cd7a3196"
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
