class AutoExtract < Formula
  release_version = "1.5.106"
  base_url = "https://releases.mrrtt.me/auto-extract"

  desc "Watches your Downloads directory (or any directory) for ZIPs and archives and automatically extracts them for you"
  homepage "https://gitlab.com/mrrttjd/auto-extract"
  version release_version

  if OS.mac? && Hardware::CPU.arm?
    url "#{base_url}/v#{release_version}/auto-extract_#{release_version}_darwin_arm64.zip"
    sha256 "59ebd41c82cd9af1e90d12a4e29ad967506992baf6a46038c5e1fa0e9df77d9f"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "#{base_url}/v#{release_version}/auto-extract_#{release_version}_darwin_amd64.zip"
    sha256 "46ce4a8c4233956d5d09165772205ef3f07b5d556caf0882997f26f7e75b9ac6"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "#{base_url}/v#{release_version}/auto-extract_#{release_version}_linux_arm64.zip"
    sha256 "fe867b1b0f8c09810943862917c88038cb511cfe966ea89f0f05fc6562e93532"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "#{base_url}/v#{release_version}/auto-extract_#{release_version}_linux_amd64.zip"
    sha256 "6cbc974c15e82016f0ee0188de9e661c0b4b02f52c1a7ad625f7d91d8f6913c9"
  end

  def install
    bin.install "auto-extract"
  end
end
