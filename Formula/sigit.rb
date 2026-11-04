# frozen_string_literal: true

# Homebrew formula for siGit Code (`sigit` binary).
class Sigit < Formula
  desc 'A modular local inference LLM coding agent. Core component of siGit Factory.'
  homepage 'https://sigit.si/code'
  version '1.7.8'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.8/sigit-macos-arm64.tar.gz'
      sha256 '6273178ea98ee3b3fa60d0c41bbabaa6493448032b99d6564880aa2ed41af2d0'
    end
    on_intel do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.8/sigit-macos-amd64.tar.gz'
      sha256 'a3ae9074055e8a83ebb5d97e5081051c3a4eb424436bbbe8edfe835b729f9be5'
    end
  end

  def install
    bin.install 'sigit'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigit --version", 1)
  end
end
