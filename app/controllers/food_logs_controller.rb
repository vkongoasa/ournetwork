class FoodLogsController < ApplicationController
  before_action :set_log, only: [:edit, :update, :destroy]

  def index
    @logs = current_user.food_logs.recent.limit(50)
    @grouped = @logs.group_by(&:logged_date)
  end

  def new
    @food_log = current_user.food_logs.new(logged_date: Date.current)
  end

  def create
    @food_log = current_user.food_logs.new(food_log_params)
    if @food_log.save
      redirect_to dashboard_path, notice: 'Meal logged!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @food_log.update(food_log_params)
      redirect_to food_logs_path, notice: 'Meal updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @food_log.destroy
    redirect_to food_logs_path, notice: 'Entry removed.'
  end

  private

  def set_log
    @food_log = current_user.food_logs.find(params[:id])
  end

  def food_log_params
    params.require(:food_log).permit(:logged_date, :meal_type, :description, :calories, :protein_g, :carbs_g, :fat_g, :notes)
  end
end
