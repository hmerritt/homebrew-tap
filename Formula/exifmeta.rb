class Exifmeta < Formula
  desc "EXIF read/write/remove tool — useful for film photographers"
  homepage "https://github.com/hmerritt/exifmeta"
  version "1.7.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/hmerritt/exifmeta/releases/download/1.7.0/exifmeta-1.7.0-macos-arm64-apple-silicon.zip"
    sha256 "227c752a8c29ec83a6c0b7dbf2c66541aac5aa4e4fe64168f942a07f638ee115"
  end

  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/hmerritt/exifmeta/releases/download/1.7.0/exifmeta-1.7.0-macos-amd64-intel.zip"
    sha256 "630275ecaeb10848e4b96a6ea879bb4799b428ed18fc3fb4c38e109d59e7a3ad"
  end

  if OS.linux? && Hardware::CPU.arm?
    url "https://github.com/hmerritt/exifmeta/releases/download/1.7.0/exifmeta-1.7.0-linux-arm64.zip"
    sha256 "5d4fadf65780c1e1e3d6a0b5dfe42ead350a100451771cc348350191fe52a655"
  end

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/hmerritt/exifmeta/releases/download/1.7.0/exifmeta-1.7.0-linux-amd64.zip"
    sha256 "4c99818cb04733f1eccec4aa4812443c23575c86a7b8806cacb315eecb433709"
  end

  def install
    bin.install "exifmeta"
  end
end
