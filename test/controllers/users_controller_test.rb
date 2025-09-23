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

    test "PUT #update updates a user" do
        user = create(:user, first_name: "test", last_name: "bar", age: 50)

        # put user_url(user) instead of "/users/#{user.id}"

        put "/users/#{user.id}", params: { 
            user: { 
                first_name: "joe" 
            } 
        }, as: :json

        assert_response :success

        user = JSON.parse(@response.body)

        user.reload
        assert_equal "joe", user.first_name
    end
end