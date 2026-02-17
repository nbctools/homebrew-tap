class OciStore < Formula
  desc "Multi-backend Docker image storage CLI tool"
  homepage "https://github.com/nbctools/oci-store"
  url "https://github.com/nbctools/oci-store/releases/download/v1.0.1-test/source.tar.gz"
  sha256 "b6e7b143446e6d66959022f90c29262de2703afc0198e636120fe8b80147770d"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "."
  end

  test do
    assert_match "Multi-Backend Docker Image Storage", shell_output("#{bin}/oci-store --help")
    assert_match "S3 storage operations", shell_output("#{bin}/oci-store s3 --help")
    assert_match "Google Cloud Storage operations", shell_output("#{bin}/oci-store gcs --help")
    assert_match "Azure Blob Storage operations", shell_output("#{bin}/oci-store azure --help")
  end
end
