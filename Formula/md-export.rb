# Written by md-export's release workflow. Change scripts/homebrew.mjs there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v1.2.0/md-export-1.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "61693c360ba06298c3c3eafa8c8f006bacc4fe5c032f9ec9cda62c1942210608"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v1.2.0/md-export-1.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3daa93f17667384dcc554d5a62af51c602fa5f4132a4bec7c67e522a2d4f0501"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v1.2.0/md-export-1.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ede2126b11131498176a9b68c7dfc42f5fcc9a253c490e424749202281bc8d9c"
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
