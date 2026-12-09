require "json"
require "open3"
require "rbconfig"
require "rubocop"

RSpec.describe RuboCop do
  let(:result) do
    root = File.expand_path("..", __dir__)
    Open3.capture3(
      RbConfig.ruby, Gem.bin_path("rubocop", "rubocop"),
      "--format", "json", "--cache", "false", "Gemfile", chdir: root
    )
  end

  it "loads the repository configuration without crashing" do
    output, errors, status = result
    expect(status.success?).to be(true), errors + output
  end

  it "inspects a Ruby file using the repository configuration" do
    expect(JSON.parse(result.first).dig("summary", "inspected_file_count"))
      .to eq(1)
  end
end
