# Written by md-export's release workflow. Change scripts/homebrew.mjs there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.0.0/md-export-2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "da41534f315eba2596378186502af9a40c3b09ddbc5a68d81f7aae4febb23c0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.0.0/md-export-2.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14aa84124d54ce86a9931d75f1996b7f4d95f448093ab20c582954639836b8bb"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.0.0/md-export-2.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82b397a24ff5abd7eba8e485bf414495bfdc694117f65310ba66e49d0235e84a"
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
