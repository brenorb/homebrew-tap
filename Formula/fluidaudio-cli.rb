class FluidaudioCli < Formula
  desc "Command-line diarization and audio inference helper for Apple Silicon Macs"
  homepage "https://github.com/FluidInference/FluidAudio"
  url "https://github.com/FluidInference/FluidAudio/archive/e396cf780c4abf8e395087467c0585d3b0d17f68.tar.gz"
  version "0.18.2-e396cf7"
  sha256 "428daf035a7aa4d5c0830d13d575d39f67576d043a5623d07eaf6047529286a6"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    ENV["SWIFTPM_DISABLE_SANDBOX"] = "1"
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "fluidaudiocli"
    bin.install ".build/release/fluidaudiocli"
    prefix.install "README.md", "LICENSE"
  end

  test do
    output = shell_output("#{bin}/fluidaudiocli process --help 2>&1")
    assert_match "Process Command Usage", output
    %w[--mode --threshold --num-speakers --output --exclusive-segments].each do |option|
      assert_match option, output
    end
  end
end
