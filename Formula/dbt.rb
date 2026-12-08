class Dbt < Formula
  desc "Build analytics the way engineers build applications"
  homepage "https://getdbt.com"
  version "2.0.17"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.17-aarch64-apple-darwin.tar.gz"
      sha256 "ee3c317e160b1ee4eafbacd8edc8b0e1389d90a1f1e1b77c9597a43466b95765"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.17-x86_64-apple-darwin.tar.gz"
      sha256 "7301816c6c035ea2f96ad2379e11f066ec8edfff3e9b0dfc8d56bbbe6ac0abc1"
    end
  end

  on_linux do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.17-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec75d4bd80060f7916b0504f0c6a8aee8e8a346cf71f5ab9154c44d2fb4be594"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.17-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f18dc7501a6f7f8304f3364e869313a61469e07ce22aed3561f18d6dd01d90b3"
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
