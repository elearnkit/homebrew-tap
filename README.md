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

Homebrew builds the CLI from the checksummed crates.io source package and
installs Rust as a build dependency. The first installation may take a few
minutes. Omit `--summary` for full metadata and validation results. The input
can also be an extracted course directory.

## Update

```sh
brew update
brew upgrade elearnkit/tap/elearning-parser
```

## Maintaining the formula

After a Rust release, verify the published crate against its registry SHA-256.
Update the archive URL and checksum in [the formula](Formula/elearning-parser.rb)
together. Open a pull request and check that the source build, style checks,
audit and sample course test pass on Linux and macOS.

## License

Apache-2.0. See [LICENSE](LICENSE).
