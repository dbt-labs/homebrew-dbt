class Dbt < Formula
  desc "Build analytics the way engineers build applications"
  homepage "https://getdbt.com"
  version "2.0.14"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.14-aarch64-apple-darwin.tar.gz"
      sha256 "ca44e86abed235343dea62d422904aa7a8df6359ce2a5d05cb76799c87f0519c"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.14-x86_64-apple-darwin.tar.gz"
      sha256 "bbcd50cb79d941456f8be30f35766ea7b3a91eafa5d45306ad417c8974e03c74"
    end
  end

  on_linux do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.14-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7a9f4dedb75f4968ddbf0fbf2bac63aa256db99c038a9b71107a3af36098e5ab"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.14-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f5d26a70ef4d115e53d21eddcb5ba910fa124d8e4529f5b9b0243decc5decd2"
    end
  end

  conflicts_with "dbt-core", because: "both formulas install the `dbt` binary"

  def install
    bin.install "dbt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dbt --version")
  end
end
