# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.7.0/md-export-2.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "b3e9596a1c99f5ea983d25163294cdabdde0053791a25a58d2fbc5f5cd50d68d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.7.0/md-export-2.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30ac957fcdcecef13139af04484f08e4117f6e076a7308c2d76a9338a89c501a"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.7.0/md-export-2.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6c7eb5574a8d839354909f577fb608b8e747fe6916a0b48f4cb1f91440361be"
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
