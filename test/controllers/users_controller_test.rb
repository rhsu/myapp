require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest

    setup do
        5.times do 
            create(:user)
        end
    end

    test "GET #index returns all users" do
        get "/users", as: :json
        assert_response :success

        users = JSON.parse(@response.body)

        assert_equal 5, users.size

        users.each do |user|
            assert user.key?("first_name") && user["first_name"].present?, "User should have a first name that is not blank"
        end
    end
end