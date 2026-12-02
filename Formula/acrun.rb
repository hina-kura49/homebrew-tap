class Acrun < Formula
  desc "Fetch AtCoder samples, test your solution locally, and get ready to submit"
  homepage "https://hina-kura49.github.io/acrun/"
  version "1.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/hina-kura49/acrun/releases/download/v1.2.0/acrun-aarch64-apple-darwin.tar.xz"
      sha256 "502a53e6524c7230ff10f8c391a2c6c4f513fd6936c99c242fd1e22d85b6cd25"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hina-kura49/acrun/releases/download/v1.2.0/acrun-x86_64-apple-darwin.tar.xz"
      sha256 "9b04f373f2aae07404e96c8e4a057425e41fec00ff5e2bec3a6e54aa917ceba2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/hina-kura49/acrun/releases/download/v1.2.0/acrun-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3ad79e8c404f433aa10d1f0bb17db20f14d303629515ffb78446ea2274076f0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/hina-kura49/acrun/releases/download/v1.2.0/acrun-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b6c4d0c47646595385e237532779c92a40dfffe2d40f8027f8ee6ed3142582b9"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "acrun"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "acrun"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "acrun"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "acrun"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
