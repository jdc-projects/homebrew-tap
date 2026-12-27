# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.1.0/md-export-2.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2cb2b3a063e75181c9c2b037069d0361fc938ef2b194314038f25b20f5ce9cc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.1.0/md-export-2.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b8750bc07069a170844f0a9888e82354a46bab8a6222c3b7362db82e8e08e398"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.1.0/md-export-2.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57ea27f24ac17776e07066ab1695c3eaa72c1e226c3e540a6b346e42c3d9733d"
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
