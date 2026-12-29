# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.6.0/md-export-2.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "bfe63ec668866ce14ee672a964a1104f9088c8f7cd06d5587e5dee75f594e970"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.6.0/md-export-2.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6685b4025d9e34934670f79da7bb77fe8a855d251e2658a5fc00e8765cdda387"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.6.0/md-export-2.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad513f90231ddbb64c5c47538e0db9e50523d4917284d66e498123ddeed7295e"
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
