# spec/controllers/example_controller_spec.rb
require "rails_helper"

RSpec.describe ExampleController, type: :controller do
  describe "GET #index" do
    it "returns { foo: 'bar' } as JSON" do
      get :index

      expect(response).to have_http_status(:ok)
      expect(response.content_type).to eq("application/json; charset=utf-8")
      expect(JSON.parse(response.body)).to eq({ "foo" => "bar" })
    end
  end
end
