require 'rspec/core/drb_loader'

RSpec.describe RSpec::Core::DRbLoader do
  it "raises DRbLoadError when drb cannot be loaded" do
    allow(described_class).to receive(:require).and_raise(LoadError)

    expect {
      described_class.load!("run examples via DRb")
    }.to raise_error(
      RSpec::Core::DRbLoadError,
      /The `drb` gem is required to run examples via DRb, .*Add the following to your Gemfile next to RSpec dependency: `gem 'drb', require: false`/
    )
  end
end
