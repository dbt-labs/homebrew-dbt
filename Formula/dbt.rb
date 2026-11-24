class Dbt < Formula
  desc "Build analytics the way engineers build applications"
  homepage "https://getdbt.com"
  version "2.0.13"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.13-aarch64-apple-darwin.tar.gz"
      sha256 "9319d38cade817afa447f3f20a3010f61bf62d0e772ecb6660edf5518bf94f7f"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.13-x86_64-apple-darwin.tar.gz"
      sha256 "98b9517a210477d4e7dc6b75eaa6033095954d7f68c5f6c9dd9f5205ab3248d6"
    end
  end

  on_linux do
    on_arm do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.13-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a50fde97c764fa5c00ca31177109452140586d519059b653e927118b3451be6"
    end
    on_intel do
      url "https://public.cdn.getdbt.com/fs/cli/fs-v2.0.13-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85fa4921572b41614966c0ad75e3f6cb8ab5288f19c21214a33f454ddae47f87"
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
