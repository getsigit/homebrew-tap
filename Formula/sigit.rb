# frozen_string_literal: true

# Homebrew formula for siGit Code (`sigit` binary).
class Sigit < Formula
  desc 'A modular local inference LLM coding agent. Core component of siGit Factory.'
  homepage 'https://sigit.si/code'
  version '1.7.11'
  license 'Apache-2.0'

  on_macos do
    on_arm do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.11/sigit-macos-arm64.tar.gz'
      sha256 'e6f11f8231087301396f3e69fa88973cba75823e72e12196221c334e6c014156'
    end
    on_intel do
      url 'https://github.com/getsigit/sigit/releases/download/v1.7.11/sigit-macos-amd64.tar.gz'
      sha256 '03ad90b24eef45ff9670eb78b186b9aedcfe91a9478c4a02dfba03949f68ea99'
    end
  end

  def install
    bin.install 'sigit'
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigit --version", 1)
  end
end
