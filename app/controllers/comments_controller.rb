class CommentsController < ApplicationController
 before_action :authenticate_user!

  def create
    travel = Travel.find(params[:travel_id])
    comment = travel.comments.build(comment_params) #buildを使い、contentとtravel_idの二つを同時に代入
    comment.user_id = current_user.id
    if comment.save
      flash[:success] = "コメントしました"
      redirect_back(fallback_location: root_path) #直前のページにリダイレクト
    else
      flash[:success] = "コメントできませんでした"
      redirect_back(fallback_location: root_path) #直前のページにリダイレクト
    end
  end

  private

    def comment_params
      params.require(:comment).permit(:content)
    end
end
