require 'rspec/core/formatters/bisect_drb_formatter'

RSpec.describe RSpec::Core::Formatters::BisectDRbFormatter do
  it "raises a clear error when drb is not available" do
    allow(RSpec::Core::DRbLoader).to receive(:load!).and_raise(
      RSpec::Core::DRbLoadError,
      "The `drb` gem is required to use the `bisect-drb` formatter"
    )

    expect {
      described_class.new(nil)
    }.to raise_error(
      RSpec::Core::DRbLoadError,
      /The `drb` gem is required to use the `bisect-drb` formatter/
    )
  end
end
