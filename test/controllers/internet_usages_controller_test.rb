require "test_helper"

class InternetUsagesControllerTest < ActionDispatch::IntegrationTest

    # setup do
    #     5.times do 
    #         create(:user)
    #     end
    # end

    test "GET #index returns all internet_usages" do
        create(:internet_usage, year: 2000, region: "North Africa") 
        get "/internet_usages", as: :json
        assert_response :success

        usages = JSON.parse(@response.body)

        assert_equal 1, usages.size

        usages.each do |usage|
            assert usage.key?("region")
            assert usage.key?("year")
            assert usage.key?("source")
            assert usage.key?("percentage")
        end
    end

    test "GET #index returns internet_usages of year 2000" do
        create(:internet_usage, year: 2000, region: "North Africa") 
        get "/internet_usages?year=2000", as: :json
        assert_response :success

        usages = JSON.parse(@response.body)

        assert_equal 1, usages.size

        usages.each do |usage|
            assert usage.key?("region")
            assert usage.key?("year")
            assert usage.key?("source")
            assert usage.key?("percentage")
        end
    end

    test "GET #index returns internet_usages of region North Africa" do
        create(:internet_usage, year: 2000, region: "North Africa") 
        get "/internet_usages?region=North Africa", as: :json
        assert_response :success

        usages = JSON.parse(@response.body)

        assert_equal 1, usages.size

        usages.each do |usage|
            assert usage.key?("region")
            assert usage.key?("year")
            assert usage.key?("source")
            assert usage.key?("percentage")
        end
    end

    test "GET #index returns internet_usages of region Africa and year 2000" do
        create(:internet_usage, year: 2000, region: "North Africa") 
        create(:internet_usage, year: 2001, region: "North Africa") 
        get "/internet_usages?region=North Africa&year=2000", as: :json
        assert_response :success

        usages = JSON.parse(@response.body)

        assert_equal 1, usages.size

        usages.each do |usage|
            assert usage.key?("region")
            assert usage.key?("year")
            assert usage.key?("source")
            assert usage.key?("percentage")
        end
    end
end