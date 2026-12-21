class Vidbmcp < Formula
  desc "VI DB MCP server — Vantage Intelligence source-catalog tools"
  homepage "https://github.com/VantageI/vidbmcp"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://tap-ozoxoz.t3.tigrisfiles.io/vidbmcp_0.2.2_darwin_arm64"
      sha256 "acb1b06124245378d92472c1cbdbc67ca8f3cfd62e419216ddd995e0b982fa9c"
    end
    on_intel do
      url "https://tap-ozoxoz.t3.tigrisfiles.io/vidbmcp_0.2.2_darwin_amd64"
      sha256 "2052375951fa8c671a90c82f01dd031d64c190c818f1073f5fd72b25e27e1c1b"
    end
  end

  on_linux do
    on_arm do
      url "https://tap-ozoxoz.t3.tigrisfiles.io/vidbmcp_0.2.2_linux_arm64"
      sha256 "510d048144ec0407059828a0ac7ccc0176f5beb9917667417a23b11423c79e5b"
    end
    on_intel do
      url "https://tap-ozoxoz.t3.tigrisfiles.io/vidbmcp_0.2.2_linux_amd64"
      sha256 "6176049dc3ac5537bf4cfb851c263b2a686350a97d6705726cb6a77443090cdc"
    end
  end

  def install
    os_part = OS.mac? ? "darwin" : "linux"
    arch_part = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "vidbmcp_#{version}_#{os_part}_#{arch_part}" => "vidbmcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vidbmcp --version")
  end
end
