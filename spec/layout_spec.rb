require 'spec_helper'
require 'erb'

describe 'Schema site navigation' do
  def partial(path)
    '<nav><button>Toggle menu</button><a href="/">Home</a></nav>' if path == 'includes/header.html.erb'
  end

  def render_layout
    template = File.read(File.expand_path('../source/layouts/layout.erb', __dir__))
    Nokogiri::HTML(ERB.new(template).result(binding))
  end

  it 'puts a skip link before the navigation and targets the page content' do
    page = render_layout { '<h1>Release History</h1>' }
    link = page.at_css('body a[href], body button')
    expect(link.text.strip).to eq('Skip to main content')
    expect(link['href']).to eq('#main-content')
    expect(page.at_css('body > header nav')).not_to be_nil
    main = page.at_css('body > main#main-content')
    expect(main['tabindex']).to eq('-1')
    expect(main.at_css('h1').text).to eq('Release History')
  end
end
