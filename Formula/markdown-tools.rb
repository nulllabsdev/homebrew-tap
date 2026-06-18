class MarkdownTools < Formula
  desc "Markdown format-management tools implemented in Go and Rust"
  homepage "https://github.com/nulllabsdev/markdown-tools"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nulllabsdev/markdown-tools/releases/download/v0.2.2/markdown-tools_v0.2.2_darwin_arm64.tar.gz"
      sha256 "7d994a89d4553cb77b2c36f204a866eb73f520fc2425105e3086a1562f0c64cd"
    end

    on_intel do
      url "https://github.com/nulllabsdev/markdown-tools/releases/download/v0.2.2/markdown-tools_v0.2.2_darwin_amd64.tar.gz"
      sha256 "6cb6cd7e84163575b8cb01c69bafaf9959c54727c542d7fec45fc8de8cfdb922"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nulllabsdev/markdown-tools/releases/download/v0.2.2/markdown-tools_v0.2.2_linux_arm64.tar.gz"
      sha256 "05dd2ec525521e238f1d7eab660345fd065b3b6e06ab86832a709a3ea7866cd8"
    end

    on_intel do
      url "https://github.com/nulllabsdev/markdown-tools/releases/download/v0.2.2/markdown-tools_v0.2.2_linux_amd64.tar.gz"
      sha256 "fe706e18addff340e1d408145bd8eb9f462604170867531ca50dbc70f764a4ad"
    end
  end

  def install
    bin.install "gomd", "rustmd"
  end

  test do
    assert_match "build v#{version}", shell_output("#{bin}/gomd -v")
    assert_match "build v#{version}", shell_output("#{bin}/rustmd -v")
  end
end
