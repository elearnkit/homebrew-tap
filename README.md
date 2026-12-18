# eLearnKit Homebrew tap

Homebrew distribution for [eLearnKit](https://elearnkit.dev/) command-line tools.
The [eLearning Parser](https://github.com/elearnkit/elearning-parser-rust) reads
course packages locally and prints JSON.

## Install

On macOS or Linux with [Homebrew](https://brew.sh/), run

```sh
brew install elearnkit/tap/elearning-parser
elearning-parser --summary course.zip
```

Homebrew installs prebuilt CLI bottles for Apple Silicon on macOS Tahoe,
Intel on macOS Sequoia, and Linux on ARM64 or x86_64. On other supported
systems, Homebrew can build from the checksummed crate using Rust. Omit `--summary` for full metadata and validation results. The input
can also be an extracted course directory.

## Update

```sh
brew update
brew upgrade elearnkit/tap/elearning-parser
```

### ZIP filenames in 0.2.1

If external SCORM metadata goes missing after upgrading, check the path in
`adlcp:location` against the XML filename. When a ZIP omits the UTF-8 flag,
0.2.1 can interpret a filename as UTF-8 where 0.2.0 used CP437. For example,
the same bytes can produce `café.xml` in 0.2.1 and `caf├⌐.xml` in 0.2.0.
To make the package portable, use the same spelling in the manifest and
archive, then recreate the ZIP with UTF-8 filenames and the UTF-8 flag set.

## Maintaining the formula

After a Rust release, verify the published crate against its registry SHA-256.
Update the archive URL and checksum in [the formula](Formula/elearning-parser.rb)
together. Open a pull request and check that the source build, style checks,
audit and sample course test pass on Linux and macOS.

## License

Apache-2.0. See [LICENSE](LICENSE).

## Building bottles

Remove the previous bottle block when updating the source version. The Formula
workflow builds and reinstalls a local bottle on each native runner. Download
the four successful artifacts, use the single-hyphen filenames from their
JSON metadata for the release assets, and attach them to the tap release
matching the crate version. Check out the source version in the installed
tap at `$(brew --repository elearnkit/tap)`. Run
`brew bottle --merge --write --no-commit /path/to/*.bottle.json` from that
tap. This modifies its installed formula. If the release branch is in a
separate clone, copy the updated formula there before committing it. With
a bottle block present, CI installs and tests the published bottles.
