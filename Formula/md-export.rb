# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with diagrams, charts and maths"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.8.0/md-export-2.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "f9af94b331eab2e0ee2b6a579af87cc59e847ad323c62cb706f1fa4852c8e5e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.8.0/md-export-2.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a9841751ce64e4770dab7f61c6e02aebd903ecb146a7322254ddb0b92795574"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.8.0/md-export-2.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e864a2dfee316fa981e6525c0666dbd0f58ccc839c5aaa19802b2b102ae1fb82"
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
