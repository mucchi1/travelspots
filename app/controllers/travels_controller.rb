class TravelsController < ApplicationController
  before_action :authenticate_user!, only: [:new, :create]

  def index
    if params[:search] == nil
      @travels = Travel.all
    elsif params[:search] == ''
      @travels = Travel.all
    else
      @travels = Travel.where("body LIKE ? ",'%' + params[:search] + '%')
    end
  end

  def new
    @travel = Travel.new
  end

  def create
    travel = Travel.new(travel_params)

    travel.user_id = current_user.id 

    if travel.save
      redirect_to :action => "index"
    else
      redirect_to :action => "new"
    end
  end

  def show
    @travel = Travel.find(params[:id])
    @comments = @travel.comments
    @comment = Comment.new
  end

  def edit
    @travel = Travel.find(params[:id])
  end

  def update
    travel = Travel.find(params[:id])
    if travel.update(travel_params)
      redirect_to :action => "show", :id => travel.id
    else
      redirect_to :action => "new"
    end
  end

  def destroy
    travel = Travel.find(params[:id])
    travel.destroy
    redirect_to action: :index
  end

  private
  def travel_params
    params.require(:travel).permit(:place,:content,:lat,:lng,:body,:image)
  end
  
end
