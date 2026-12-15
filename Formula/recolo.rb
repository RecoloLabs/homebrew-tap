class Recolo < Formula
  desc "Self-improving memory for coding agents"
  homepage "https://recolo.sh"
  version "0.1.5"
  license "All rights reserved"

  base_url = "https://github.com/RecoloLabs/recolo/releases/download/v#{version}"

  on_macos do
    if Hardware::CPU.arm?
      url "#{base_url}/recolo_darwin_arm64.tar.gz"
      sha256 "e5fd9b952074e3c23e8618f5ad871ac7ad4d8441892310bb70cfb58d708c5c35"
    else
      url "#{base_url}/recolo_darwin_amd64.tar.gz"
      sha256 "ebe05a4c5e021f3557013d8a421ab19a6ea0f019cfbab483c68a8075cc289620"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "#{base_url}/recolo_linux_arm64.tar.gz"
      sha256 "ad851e3ec4eb67cb5cd3e5cca8842371db95cdc8d8b2557c6b7b826cb31f2c71"
    else
      url "#{base_url}/recolo_linux_amd64.tar.gz"
      sha256 "7700fa92d1aa921808a6f26207dff3176b96faaad95b664ca0a50af826546dc9"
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
