require "test_helper"

class ExamplesControllerTest < ActionDispatch::IntegrationTest
  test "GET #index returns { foo: 'bar' } as JSON" do
    get "/examples"  # Assuming you have a route for ExamplesController#index
    assert_response :success
    expected = { "foo" => "bar" }
    assert_equal expected, JSON.parse(@response.body)
  end
end