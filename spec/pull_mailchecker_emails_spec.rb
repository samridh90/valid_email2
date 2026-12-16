require "spec_helper"
require "net/http"
require "tmpdir"

describe "pull_mailchecker_emails.rb" do
  let(:script) { File.expand_path("../pull_mailchecker_emails.rb", __dir__) }

  it "skips blank lines in the source lists" do
    allow(Net::HTTP).to receive(:get_response).and_return(double(body: "foo.com\n\nbar.com\n"))

    Dir.mktmpdir do |dir|
      Dir.mkdir(File.join(dir, "config"))
      File.write(File.join(dir, "config/disposable_email_domains.txt"), "existing.com\n")

      Dir.chdir(dir) { load script }

      expect(File.read(File.join(dir, "config/disposable_email_domains.txt")).split("\n")).to eq(%w[bar.com existing.com foo.com])
    end
  end
end
