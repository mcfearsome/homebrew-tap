class Lectern < Formula
  desc "Check, build and inspect Lectern interview-practice packs"
  homepage "https://lectern.tools"
  url "https://updates.lectern.tools/cli/lectern-0.3.2-macos.tar.gz"
  sha256 "e2da8ad9ccc72d68ae1b779c9221aaa312dd4fcb01daecbedbcbeca0babcef47"
  license :cannot_represent

  depends_on :macos

  def install
    bin.install "lectern"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lectern --version")
    system bin/"lectern", "check", "--help"
  end
end
