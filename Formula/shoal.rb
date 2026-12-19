class Shoal < Formula
  desc "Structured, typed, sandbox-aware shell"
  homepage "https://github.com/alliecatowo/shoal"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alliecatowo/shoal/releases/download/v0.3.0/shoal-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "d228cfd50f3c1e94aef38acf33d373fd3ca118f77a1195ead512c4fa28e76c0b"
    end
    on_intel do
      url "https://github.com/alliecatowo/shoal/releases/download/v0.3.0/shoal-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "485d40a12eb2324daf4b96b4b1b83c3e6548c8bc4bad80e87ae535da551ed363"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alliecatowo/shoal/releases/download/v0.3.0/shoal-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f3936ed09c98c48268fd55dff765ba4aafa261d148ecac94e42a64a2dff4a836"
    end
    on_intel do
      url "https://github.com/alliecatowo/shoal/releases/download/v0.3.0/shoal-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aff79b149edc1e5743389c19f0a858371004d76aa55948a6ee14f8aaf03ec2c2"
    end
  end

  def install
    # The archive holds one directory of prebuilt executables plus docs.
    bin.install Dir["shoal*"].select { |f| File.file?(f) && File.executable?(f) }
    man1.install Dir["man/*.1"] if Dir.exist?("man")
    bash_completion.install "completions/shoal.bash" => "shoal" if File.exist?("completions/shoal.bash")
    zsh_completion.install "completions/_shoal" if File.exist?("completions/_shoal")
    fish_completion.install "completions/shoal.fish" if File.exist?("completions/shoal.fish")
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shoal --version")
  end
end
