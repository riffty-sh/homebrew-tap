class Riffty < Formula
  desc "Deterministic code verification & surgical remediation engine (Python, JS/TS, Java) with empirical A/B proof (riffty-ab)"
  homepage "https://github.com/riffty-sh/riffty"
  version "0.4.1"
  license "MIT"

  # Pre-compiled release binaries (no Rust compiler required on user machines).
  # Verified SHA-256 digests from GitHub Releases; updated automatically by release.yml on new tags (e.g. v0.4.2).
  on_macos do
    on_arm do
      url "https://github.com/riffty-sh/riffty/releases/download/v#{version}/riffty-aarch64-apple-darwin.tar.gz"
      sha256 "8e2b3ce401304daa4fa0dfb9d2e72107003d9edff3254a5190b67c888198a4a9"
    end

    on_intel do
      url "https://github.com/riffty-sh/riffty/releases/download/v#{version}/riffty-x86_64-apple-darwin.tar.gz"
      sha256 "33f2be8d7781c398afa4b7675df7ebd3d36920413ac26ac5fd502ebd4e811e94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/riffty-sh/riffty/releases/download/v#{version}/riffty-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb68988370b1443d43c76dd00ce917a690d7b93bb7219f026ff44012422c1385"
    end

    on_intel do
      url "https://github.com/riffty-sh/riffty/releases/download/v#{version}/riffty-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d617aac9f1847335a8e68a19ea8f623a8d7baf4007282b1bf7c4cdf1da197bdd"
    end
  end

  def install
    bin.install "riffty"
    bin.install "riffty-ab"
    bin.install "riffty_mcp" if File.exist?("riffty_mcp")
    bin.install_symlink "riffty" => "rfft"
    prefix.install "LICENSE" if File.exist?("LICENSE")
    prefix.install "NOTICE" if File.exist?("NOTICE")
    prefix.install "THIRD_PARTY_NOTICES" if File.exist?("THIRD_PARTY_NOTICES")
  end

  def caveats
    <<~EOS
      `riffty` (and shorthand `rfft`) installed with zero external runtime dependencies.
      Python (Tier 1+2), JS/TS (Tier 1+2), and Java (Tier 1) are built-in.
      Java Tier 2 (bundled JDK 25 + Leyden AOT + Error Prone/Picnic) auto-hydrates on first `.java` check,
      or can be pre-installed for offline/CI use via:
        riffty runtime install java-tier2
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/riffty --version")
    assert_match version.to_s, shell_output("#{bin}/rfft --version")
    assert_match version.to_s, shell_output("#{bin}/riffty-ab --version")
    assert_match "python (Tier 1+2)", shell_output("#{bin}/riffty plugin status")
  end
end
