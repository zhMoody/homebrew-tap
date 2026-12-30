cask "meshlink" do
  version "1.0.12"
  sha256 "dbaabe89daf75a04c692d148087ba624b28c1eb1b8e9a6f5a00c0093db0dfc0b"

  url "https://github.com/zhMoody/meshlink-releases/releases/download/v#{version}/meshlink-#{version}-macos-arm64.pkg"
  name "MeshLink"
  desc "Zero-account private mesh network with WireGuard, NAT traversal and MagicDNS"
  homepage "https://github.com/zhMoody/meshlink-releases"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  pkg "meshlink-#{version}-macos-arm64.pkg"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "/Applications/MeshLink.app"],
                   sudo: true,
                   must_succeed: false
  end

  uninstall script: {
    executable: "/usr/local/lib/meshlink/uninstall.sh",
    sudo:       true,
  }
end
