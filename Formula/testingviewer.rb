class TestingViewer < Formula
  desc "Command-line utility for reading, querying, and manipulating YAML files"
  homepage "https://gitlab.seznam.net/vojtech.stursa/tool_testing_viewer.git"
  license "MIT"
  head "https://gitlab.seznam.net/vojtech.stursa/tool_testing_viewer.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://sbrowser.dev.dnsz.cz/vojtech.stursa/artefacts/testingviewer/testingviewer-v0.0.5-arm64-apple-darwin.tar.gz"
      sha256 "858b8a3e026ce51dab037d415199da8c1e39d8ce0aa8da18d4ac4fd661235414"
    else
      url "https://sbrowser.dev.dnsz.cz/vojtech.stursa/artefacts/testingviewer/testingviewer-v0.0.5-x86_64-apple-darwin.tar.gz"
      sha256 "c340cd5651cfe5f15c6ac590c18ca89a5682f762e37824cf83f578e58d6efcef"
    end
  end

  def install
    bin.install "testingviewer"
  end

  test do
    # Test basic functionality
    (testpath/"test.yaml").write <<~EOS
      name: Test
      version: 1.0
      items:
        - first
        - second
    EOS

    # Test query
    output = shell_output("#{bin}/testingviewer #{testpath}/test.yaml -q name")
    assert_match "Test", output

    # Test version
    assert_match "v0.0.5", shell_output("#{bin}/testingviewer --version")
  end
end
