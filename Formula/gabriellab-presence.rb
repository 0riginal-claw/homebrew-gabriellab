# Homebrew formula for gabriellab-presence
# Tap: brew tap 0riginal-claw/gabriellab
# Install: brew install 0riginal-claw/gabriellab/gabriellab-presence

class GabrielabPresence < Formula
  desc "Lab identity beacon for gabriellab — S&P 500 per-ticker mastery lab"
  homepage "https://github.com/0riginal-claw/gabriellab-presence"
  url "https://github.com/0riginal-claw/gabriellab-presence/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "b477d33e3230209e8cffacd14078cd0f32eb22730ab72d23c5523548f98c469e"
  license "MIT"
  version "0.0.1"

  depends_on "python@3.11"

  def install
    libexec.install "identity.py"
    (bin/"gabriellab-presence").write <<~EOS
      #!/bin/bash
      exec "#{Formula["python@3.11"].opt_bin}/python3" "#{libexec}/identity.py" "$@"
    EOS
  end

  test do
    output = shell_output("#{bin}/gabriellab-presence")
    assert_match "gabriellab-presence", output
    assert_match "0.0.1", output
  end
end
