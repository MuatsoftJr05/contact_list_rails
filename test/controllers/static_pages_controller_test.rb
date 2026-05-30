require "test_helper"

class StaticPagesControllerTest < ActionDispatch::IntegrationTest
  test "root page loads with bootstrap 4 assets" do
    get root_url
    assert_response :success

    assert_select "link[href*='bootstrap@4.6.2']"
    assert_select "script[src*='jquery@3.6.0']"
    assert_select "script[src*='popper.js@1.16.1']"
    assert_select "script[src*='bootstrap@4.6.2']"
    assert_select "div.jumbotron"
  end
end
