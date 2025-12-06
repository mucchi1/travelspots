class Travel < ApplicationRecord
  belongs_to :user 
  has_one_attached :image
  has_many :comments, dependent: :destroy

  def show
    @travel = Travel.find(params[:id])
  end

end
