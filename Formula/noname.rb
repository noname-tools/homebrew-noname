class Noname < Formula
  desc "Quiet terminal UI for Claude Code, written in Rust"
  homepage "https://github.com/noname-tools/noname"
  version "0.4.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-aarch64-apple-darwin.tar.gz"
      sha256 "fbdd83a3903d72fe79c1149e4d62f01544fe1b4744e377ef7c5cdb825a0b896e"
    end
    on_intel do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-x86_64-apple-darwin.tar.gz"
      sha256 "32ef48c60bec861703eaea2a7b7a07e89e4bf3da323a66859a32e2fa2394eee3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26f85fc475628960965fd226e42e8293c7c29866c1471d5283dba1753809bac3"
    end
    on_intel do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9db4f5e6c635d8750887e4b60b7afe059529d179a8623bcf99e66dc6e193e48d"
    end
  end

  def install
    bin.install "noname"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noname --version")
  end
end
