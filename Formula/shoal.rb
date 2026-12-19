class Shoal < Formula
  desc "Structured, typed, sandbox-aware shell"
  homepage "https://github.com/alliecatowo/shoal"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/alliecatowo/shoal/releases/download/v0.2.1/shoal-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "db46f7603dbab17b787f00205bebfddde43efe77b074c12f860e9947a9940bf9"
    end
    on_intel do
      url "https://github.com/alliecatowo/shoal/releases/download/v0.2.1/shoal-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "5afd63362e38dbe62a16f05ca51ad71c157a42b842339010d778e6b440a60181"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alliecatowo/shoal/releases/download/v0.2.1/shoal-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0613c2765aa853120f878e9cf10f96d91b20ace243235c87c66f2ca40a5a84f2"
    end
    on_intel do
      url "https://github.com/alliecatowo/shoal/releases/download/v0.2.1/shoal-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2359f267d150ca9053cd30362e337b9f7ba56c297d14042c469a7307bbbd13df"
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
