# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.5.1/md-export-2.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "fb0e4c59ad602257331af9ea8d8798f0dd7c68dc61c849ab9366d2e8e802ad06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.5.1/md-export-2.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8942252a4a1b6ff8445b7ea34650c00efbe8457e67b8cfd4d1573e6db9510f8c"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.5.1/md-export-2.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8e24f175033e07cfe23b15bb4aa0dce8ca9e7afbcf07c0b9e9fb0fd36dc04ec"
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
