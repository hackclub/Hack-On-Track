require "rails_helper"

RSpec.describe DevlogsHelper, type: :helper do
  describe "#render_devlog_description" do
    it "renders markdown formatting and preserves single line breaks" do
      devlog = Devlog.new(description: "Built **the thing**\nand shipped it")

      html = helper.render_devlog_description(devlog)

      expect(html).to include("<strong>the thing</strong>")
      expect(html).to include("<br />")
    end

    it "renders links, lists, code blocks, and tables" do
      description = <<~MARKDOWN
        Visit https://example.com

        - first
        - second

        ```ruby
        puts "hi"
        ```

        | a | b |
        |---|---|
        | 1 | 2 |
      MARKDOWN
      devlog = Devlog.new(description: description)

      html = helper.render_devlog_description(devlog)

      expect(html).to include(%(<a href="https://example.com">https://example.com</a>))
      expect(html).to include("<li>first</li>")
      expect(html).to include(%(<code class="language-ruby">))
      expect(html).to include("<table>")
    end

    it "does not render raw HTML from the description" do
      devlog = Devlog.new(description: "<script>alert('xss')</script>")

      html = helper.render_devlog_description(devlog)

      expect(html).not_to include("<script>")
      expect(html).to include("<!-- raw HTML omitted -->")
    end
  end
end
