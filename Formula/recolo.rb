class Recolo < Formula
  desc "Self-improving memory for coding agents"
  homepage "https://recolo.sh"
  version "0.1.6"
  license "All rights reserved"

  base_url = "https://github.com/RecoloLabs/recolo/releases/download/v#{version}"

  on_macos do
    if Hardware::CPU.arm?
      url "#{base_url}/recolo_darwin_arm64.tar.gz"
      sha256 "2ec9b2e49fee08df4a69bdcdeeb710dde552011bc259cd6d1aeb85813b628a50"
    else
      url "#{base_url}/recolo_darwin_amd64.tar.gz"
      sha256 "eeafe491ea7395f70d2163a6b4ad3806b9037723da907db401ec225c8848c601"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "#{base_url}/recolo_linux_arm64.tar.gz"
      sha256 "d863635a02bb73414258bbc621ab8c68252c56acb3dec48ce0295724745231ee"
    else
      url "#{base_url}/recolo_linux_amd64.tar.gz"
      sha256 "31fae5020324c7d305869a2b07b0bb91cbaae433d1a11c702eb7938cc9d39359"
    end
  end

  livecheck do
    url "https://github.com/RecoloLabs/recolo/releases/latest"
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  def install
    bin.install "recolo"

    # cobra-generated completion scripts; `--agent`/`--project` suggestions
    # need a credential but give up after two seconds, so this stays fast.
    (bash_completion/"recolo").write Utils.safe_popen_read("#{bin}/recolo", "completion", "bash")
    (zsh_completion/"_recolo").write Utils.safe_popen_read("#{bin}/recolo", "completion", "zsh")
    (fish_completion/"recolo.fish").write Utils.safe_popen_read("#{bin}/recolo", "completion", "fish")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/recolo --version")
  end
end
