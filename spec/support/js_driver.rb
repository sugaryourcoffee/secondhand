# Browser for the JavaScript specs (js: true), selected with JS_DRIVER:
#
#   JS_DRIVER=headless_chrome   (default) Chrome/Chromium via chromedriver
#   JS_DRIVER=firefox           Firefox via geckodriver
#   JS_DRIVER=headless_firefox  headless Firefox via geckodriver
#
# The browser and its driver binary have to be installed separately.
# Chrome runs with --no-sandbox because its own sandbox does not start when
# running as root or without user namespaces, as is common in CI.
Capybara.register_driver :headless_chrome do |app|
  options = Selenium::WebDriver::Chrome::Options.new
  options.binary = ENV['CHROME_BIN'] if ENV['CHROME_BIN']
  %w[--headless --no-sandbox --disable-dev-shm-usage --disable-gpu
     --window-size=1400,1400].each { |arg| options.add_argument(arg) }
  Capybara::Selenium::Driver.new(app, browser: :chrome, options: options)
end

Capybara.register_driver :firefox do |app|
  Capybara::Selenium::Driver.new(app, browser: :firefox)
end

Capybara.register_driver :headless_firefox do |app|
  options = Selenium::WebDriver::Firefox::Options.new
  options.add_argument('-headless')
  Capybara::Selenium::Driver.new(app, browser: :firefox, options: options)
end

Capybara.javascript_driver = ENV.fetch('JS_DRIVER', 'headless_chrome').to_sym
