class Recolo < Formula
  desc "Self-improving memory for coding agents"
  homepage "https://recolo.sh"
  version "0.1.4"
  license "All rights reserved"

  base_url = "https://github.com/RecoloLabs/recolo/releases/download/v#{version}"

  on_macos do
    if Hardware::CPU.arm?
      url "#{base_url}/recolo_darwin_arm64.tar.gz"
      sha256 "c37f28db659f28da8c36b4a0df4bfada120cace182adc23433952f2b5ecbe05c"
    else
      url "#{base_url}/recolo_darwin_amd64.tar.gz"
      sha256 "5164f7995df4a7362d1cf10dcfa822b70c990c6b53ab333464e7b881ada679a7"
    end
  end
  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "#{base_url}/recolo_linux_arm64.tar.gz"
      sha256 "7b0d632455f7560c0df7467a4e0c4f2971f345a82386846e1f3eef783a8c76bd"
    else
      url "#{base_url}/recolo_linux_amd64.tar.gz"
      sha256 "f07e4b65f344b20f681daae94bf9d72eb913f09d1f2add6f393ff31c39db1ed5"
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
