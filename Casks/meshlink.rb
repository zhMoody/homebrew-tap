cask "meshlink" do
  version "1.0.11"
  sha256 "19c11429d5f671271e61951be87fb102ee851f525a0d0bdef4db0c78f3cec96a"

  url "https://github.com/zhMoody/MeshLink/releases/download/v#{version}/meshlink-#{version}-macos-arm64.pkg"
  name "MeshLink"
  desc "Zero-account private mesh network with WireGuard, NAT traversal and MagicDNS"
  homepage "https://github.com/zhMoody/MeshLink"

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
