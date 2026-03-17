class Tipper < Formula
  desc "Split the bill"
  homepage "https://github.com/ainijio/tipper"
  url "https://github.com/ainijio/tipper/archive/refs/tags/v1.0.tar.gz"
  sha256 "ae8e08b6a7c4b26115ec10a8acd49241f6786a7e9667ee32c16570441f7c5374"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "-o", bin/"tipper", "."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tipper --version")
  end
end

