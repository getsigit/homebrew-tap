# frozen_string_literal: true

# Homebrew formula for siGit Code (`sigit` binary).
class Sigit < Formula
  desc 'A modular local inference LLM coding agent. Core component of siGit Factory.'
  homepage 'https://sigit.si/code'
  version '1.7.12'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.12/sigit-macos-arm64.tar.gz'
      sha256 '5a29ebf9d38f32be03497d739bb1292ce716fbcdba85630b228ebbefd2f744d1'
    end
    on_intel do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.12/sigit-macos-amd64.tar.gz'
      sha256 '025831df729885994a1cdca782fd9ccc4d8e1ec57c8dfa7e98cc79f0993701de'
    end
  end

  def install
    bin.install 'sigit'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigit --version", 1)
  end
end
