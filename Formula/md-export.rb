# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.4.0/md-export-2.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "b27cafe4b6bee6f5731bd41837e3ea6bf695114ceda3f91245ccb42d823ca48f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.4.0/md-export-2.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51fd84fc931b993c78655fe3106c809a4d7561b8d207bedec91a9ce9c3b4d5bb"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.4.0/md-export-2.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8081514fcef0444bca5e787a0faef05b9f4337e69074332b0e86d6a894c5df61"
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
