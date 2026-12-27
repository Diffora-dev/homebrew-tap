# Template for Diffora-dev/homebrew-tap/Formula/diffora.rb.
# render.sh fills in the version and checksums; the release workflow runs it on
# every tag.
class Diffora < Formula
  desc "Draws a repo as a metro-style map and lights up what a PR changed"
  homepage "https://github.com/Diffora-dev/diffora"
  license "Apache-2.0"

  head do
    url "https://github.com/Diffora-dev/diffora.git", branch: "main"
    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/Diffora-dev/diffora/releases/download/v0.2.0/diffora-darwin-arm64.tar.gz"
      sha256 "9e30ef81d953924838614faf97142ea3a85645ba339c9e4359dc4dccc368c228"
    end
    on_intel do
      url "https://github.com/Diffora-dev/diffora/releases/download/v0.2.0/diffora-darwin-amd64.tar.gz"
      sha256 "35c0c2356ab7eec834ed64fd5ab101aeed03900f97c99b2865c46b0a6cc40b86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Diffora-dev/diffora/releases/download/v0.2.0/diffora-linux-arm64.tar.gz"
      sha256 "71f7bac221dca0bcfe30ed2a4a702980dfd7c67d1dc92054a787ff9d399926f7"
    end
    on_intel do
      url "https://github.com/Diffora-dev/diffora/releases/download/v0.2.0/diffora-linux-amd64.tar.gz"
      sha256 "b486e5811727c2d2ae448d615dbcc42f26674d575c2289fe5ece68b26e794d79"
    end
  end

  def install
    # --HEAD builds from source; releases ship a prebuilt binary.
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/diffora"
    else
      bin.install "diffora"
    end
  end

  test do
    # No arguments prints usage and exits 2.
    output = shell_output("#{bin}/diffora 2>&1", 2)
    assert_match "diffora init", output
  end
end
