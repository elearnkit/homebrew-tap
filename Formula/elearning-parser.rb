class ElearningParser < Formula
  desc "Parse SCORM, AICC, cmi5 and xAPI course packages into JSON"
  homepage "https://elearnkit.dev/"
  url "https://static.crates.io/crates/elearning-parser/elearning-parser-0.2.1.crate"
  sha256 "72add68753fba279c69295fb29066aec3c884e9c3c809ece726486268666200c"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/elearnkit/homebrew-tap/releases/download/v0.2.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "63bc6c93052e57ede3db4f751aaadc4143db38abb703701e5a2d1faa1a875631"
    sha256 cellar: :any_skip_relocation, sequoia:      "805538701127bece86a5a1b6e538039af91375e58563a9510a9c1778db490979"
    sha256 cellar: :any,                 arm64_linux:  "09c5f4e0b955c710b34b323f1d8edebe0a258317e368e66b47da63adf8ece2b8"
    sha256 cellar: :any,                 x86_64_linux: "a00ccaab6fa8f5d9743d83c396ba83925a0e9834666b7bd683d2f45f94b33905"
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
