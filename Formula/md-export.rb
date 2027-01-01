# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with diagrams, charts and maths"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.9.0/md-export-2.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "29c1519989771a3426dd6512048e01d1af68b9e19d7f7ef837705263e5fa1f7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.9.0/md-export-2.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "faac7e493f2dda4d19759cfd69cf8d2b595ebee1de4641e2ed8878714090d8c9"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.9.0/md-export-2.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5927093b7791c7136ddb12f3122bf65d6fc4fa4822778d760c066260477f8a54"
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
