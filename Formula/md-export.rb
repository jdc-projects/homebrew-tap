# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with diagrams, charts and maths"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.9.1/md-export-2.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "abe690c3ad554b545361771213568bfdf8985e9ad571c5e7df6ab601de30bc59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.9.1/md-export-2.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "716c1b69e1d23db3e4a3b8a99feeb00e7342dcfcf2d286f1ae53099d25d085f2"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.9.1/md-export-2.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "87c267dac202af0395ed924b152a63371d2698f8b901c7b480c97b1bfcdda2c7"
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
