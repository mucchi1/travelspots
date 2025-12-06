class UsersController < ApplicationController
  # ログインしていないユーザーはログインページへ
  before_action :authenticate_user!
  def show
    @user = current_user
    @travels = @user.travels.order(created_at: :desc)
  end
end
