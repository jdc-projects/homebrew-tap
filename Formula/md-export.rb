# Written by md-export's release workflow. Change scripts/homebrew.ts there instead.
class MdExport < Formula
  desc "Convert Markdown to PDF, Word, HTML or PNG, with Mermaid diagrams"
  homepage "https://md-export.jdc-projects.dev/"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.5.0/md-export-2.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "5a24b4f5bea0107e0339bcd6573380a83cfe18ae7bd48d326f0c279ef68b8fbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.5.0/md-export-2.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11573bb36b81ffa562fc09457def0353a05b092b53dc2fbb91963dec76b68996"
    end
    on_intel do
      url "https://github.com/jdc-projects/md-export/releases/download/v2.5.0/md-export-2.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "856ec80cd5209fbd2cf685f4ad49aa05e0650b20c112ce6bc65d90e36cde5394"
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
