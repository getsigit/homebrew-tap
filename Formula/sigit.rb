# frozen_string_literal: true

# Homebrew formula for siGit Code (`sigit` binary).
class Sigit < Formula
  desc 'A modular local inference LLM coding agent. Core component of siGit Factory.'
  homepage 'https://sigitcode.com/'
  version '1.7.13'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.13/sigit-macos-arm64.tar.gz'
      sha256 '00ad9bf74df917340e20991d103989718ebe2c05041046c408f04b26deed4f27'
    end
    on_intel do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.13/sigit-macos-amd64.tar.gz'
      sha256 'ce1b436fc38fc263f15ee96741dd3b5f03a3ac8e13b3ee921612ec3a313ca2fe'
    end
  end

  def install
    bin.install 'sigit'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigit --version", 1)
  end
end
