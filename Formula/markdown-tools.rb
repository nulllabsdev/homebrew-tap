class MarkdownTools < Formula
  desc "Markdown format-management tools implemented in Go and Rust"
  homepage "https://github.com/nulllabsdev/markdown-tools"
  version "0.2.0-rc1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nulllabsdev/markdown-tools/releases/download/v0.2.0-rc1/markdown-tools_v0.2.0-rc1_darwin_arm64.tar.gz"
      sha256 "a3aebc314a3596f0e3af1c44b947b62d9550ac72c22a10f01eb40edb2f08c796"
    end

    on_intel do
      url "https://github.com/nulllabsdev/markdown-tools/releases/download/v0.2.0-rc1/markdown-tools_v0.2.0-rc1_darwin_amd64.tar.gz"
      sha256 "f72a61c338ce1b19bdc3e90e7cdbe79a66cb6a67f25e54709e15085ce78a5e09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nulllabsdev/markdown-tools/releases/download/v0.2.0-rc1/markdown-tools_v0.2.0-rc1_linux_arm64.tar.gz"
      sha256 "dd6a593b498b337bea9f402cf6bf676a410ef4b7fa3d8e2ac9e238011537d365"
    end

    on_intel do
      url "https://github.com/nulllabsdev/markdown-tools/releases/download/v0.2.0-rc1/markdown-tools_v0.2.0-rc1_linux_amd64.tar.gz"
      sha256 "80b0679eefeadaa7cbeabb34697ddf8615130ffa82e6816bf8708382fbae0271"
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
