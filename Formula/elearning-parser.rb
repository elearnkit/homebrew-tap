class ElearningParser < Formula
  desc "Parse SCORM, AICC, cmi5 and xAPI course packages into JSON"
  homepage "https://elearnkit.dev/"
  url "https://static.crates.io/crates/elearning-parser/elearning-parser-0.2.0.crate"
  sha256 "53b160573264eb39c183c317ae02356d60751ba438d7b4f906da8f3378f3fa98"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/elearnkit/homebrew-tap/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "9b4f590f58d13a50767b9f2783861e791164eb3d5a5b57568a484f7b060f09b0"
    sha256 cellar: :any_skip_relocation, sequoia:      "602b25d8eb1d70a0df624c7a2d9f9ce3b4b97378192fe8150b711d5ff95720b9"
    sha256 cellar: :any,                 arm64_linux:  "8ec41a47e3ac79471a63a7a2da9ce04f95c679251e7587a051083d5f8e02371a"
    sha256 cellar: :any,                 x86_64_linux: "1cd73bd820d1bb6693c8f9baaa6eecffe89d3f6f4d4b75d942aa4cbeea1f847a"
  end

  depends_on "rust" => :build

  deny_network_access!

  def fetch
    system "cargo", "fetch", *std_cargo_fetch_args
  end

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    (testpath/"imsmanifest.xml").write <<~XML
      <manifest identifier="demo">
        <metadata><schemaversion>1.2</schemaversion></metadata>
        <organizations><organization identifier="org">
          <title>Offline course</title>
          <item identifier="i" identifierref="r"/>
        </organization></organizations>
        <resources><resource identifier="r" href="index.html" scormtype="sco"/></resources>
      </manifest>
    XML
    (testpath/"index.html").write "<p>Lesson</p>"
    result = JSON.parse(shell_output("#{bin}/elearning-parser --summary ."))
    assert_equal "SCORM_12", result.fetch("moduleType")
    assert_equal "index.html", result.fetch("launchUrl")
    assert_equal "Offline course", result.fetch("title")
  end
end
