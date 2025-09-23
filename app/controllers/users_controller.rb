class UsersController < ApplicationController

  skip_before_action :verify_authenticity_token

  def index
    @users = User.all

    render
  end

  def update
    @user = User.find(params["id"])

    @user.update(user_params)

    render :user
  end

  private

  def user_params
    params.require(:user).permit(:first_name, :last_name, :age)
  end

end