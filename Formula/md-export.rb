# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.2.1/md-export-2.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "27cf16edd40bebbe57d5d9b8fcbf40b6985ac4b93b2d3f1bc465f97456be349d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.2.1/md-export-2.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0dc5a70946f4e2b963bc75152493fcc2be49dc7117cfb21d1de77d9d6a2ce84c"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.2.1/md-export-2.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03eabcc13ae923206c68419a1e4c2d4afbffdd8956e3eb731e3fa7e139aba9d1"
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
