# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.3.0/md-export-2.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "f4e1bff6f4f4c04ebc4ce50a3ae21fd274065b76587d808b1ad47e41ac0728ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.3.0/md-export-2.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6c02cc571c4dc79447bc6466806eda91ec63bfb890e7a2c4d70d7047181d0ce3"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.3.0/md-export-2.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "261fec4a8f7f8caea45746edb29fbcb1aa461e398941d75126e7760b63d7d3a8"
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
