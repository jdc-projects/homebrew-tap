# Written by md-export's release workflow. Change scripts/homebrew.mjs there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v1.3.0/md-export-1.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "15822f4fe1faef9f60aea1a390a28558e0aa0857fd31030bc3eab6a186cbecff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v1.3.0/md-export-1.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d73fea7fead03b08b6b4ee4bc949bd1987b5216a4b75c316c0c5d8472045451"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v1.3.0/md-export-1.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "79e19cb43790d3095f8e61a59d433e01da2dbf53e87777b7aa83e1a73996737e"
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
