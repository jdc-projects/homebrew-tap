# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.2.0/md-export-2.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "fb32dd1ade3490fb2803b2420336ca32475073e65b46c5f5bf59fc8011564ad7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.2.0/md-export-2.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "352cc76bb49f35eaba6eb9663ccff10aa72d14603b2978d96c0c98f0f7f0cc60"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.2.0/md-export-2.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "058d5f03836cb3186ec32430d27bcefc933f682b55bbf9ca560afb68b9893a52"
    end
  end

  def install
    # It finds its plugins and Bun beside the real program.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"md-export"
  end

  test do
    assert_equal "md-export #{version}", shell_output("#{bin}/md-export --version").strip
    (testpath/"page.md").write <<~MARKDOWN
      # Page

      ```mermaid
      graph LR; a --> b
      ```
    MARKDOWN
    system bin/"md-export", "convert", "page.md"
    assert_equal "%PDF-", (testpath/"page.pdf").binread(5)
  end
end
