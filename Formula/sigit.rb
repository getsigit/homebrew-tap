# frozen_string_literal: true

# Homebrew formula for siGit Code (`sigit` binary).
class Sigit < Formula
  desc 'A modular local inference LLM coding agent. Core component of siGit Factory.'
  homepage 'https://sigit.si/code'
  version '1.7.10'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.10/sigit-macos-arm64.tar.gz'
      sha256 '2802e3a5a430e72b3c448e83e68509ad5668e4a19873b0ff0c917575400036f1'
    end
    on_intel do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.10/sigit-macos-amd64.tar.gz'
      sha256 'ab11cb079bb1a90e3534d3efe6ffd80cb98d4ca4ea43b378f25882acbf671bf5'
    end
  end

  def install
    bin.install 'sigit'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigit --version", 1)
  end
end
