# frozen_string_literal: true

# Homebrew formula for siGit Code (`sigit` binary).
class Sigit < Formula
  desc 'A modular local inference LLM coding agent. Core component of siGit Factory.'
  homepage 'https://sigit.si/code'
  version '1.7.9'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.9/sigit-macos-arm64.tar.gz'
      sha256 '30d7b8ae919c9512de191e23056927e3b2e2beb220d6efe36b69f390886f8b87'
    end
    on_intel do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.9/sigit-macos-amd64.tar.gz'
      sha256 'fd25b07ee398866d64d9400d7d57696b872456a959eb4faa39debadb9a722d65'
    end
  end

  def install
    bin.install 'sigit'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigit --version", 1)
  end
end
