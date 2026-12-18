class ElearningParser < Formula
  desc "Parse SCORM, AICC, cmi5 and xAPI course packages into JSON"
  homepage "https://elearnkit.dev/"
  url "https://static.crates.io/crates/elearning-parser/elearning-parser-0.2.1.crate"
  sha256 "72add68753fba279c69295fb29066aec3c884e9c3c809ece726486268666200c"
  license "Apache-2.0"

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
