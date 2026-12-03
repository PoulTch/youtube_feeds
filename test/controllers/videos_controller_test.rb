require "test_helper"

class VideosControllerTest < ActionDispatch::IntegrationTest
  test "should redirect unauthenticated user to login" do
    get root_url
    assert_redirected_to %r{/login}
  end
end
