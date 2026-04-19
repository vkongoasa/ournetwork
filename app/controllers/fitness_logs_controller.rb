class FitnessLogsController < ApplicationController
  before_action :set_log, only: [:edit, :update, :destroy]

  def index
    @logs = current_user.fitness_logs.recent.limit(30)
  end

  def new
    @fitness_log = current_user.fitness_logs.new(logged_date: Date.current)
  end

  def create
    @fitness_log = current_user.fitness_logs.new(fitness_log_params)
    if @fitness_log.save
      redirect_to dashboard_path, notice: 'Workout logged!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @fitness_log.update(fitness_log_params)
      redirect_to fitness_logs_path, notice: 'Workout updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @fitness_log.destroy
    redirect_to fitness_logs_path, notice: 'Entry removed.'
  end

  private

  def set_log
    @fitness_log = current_user.fitness_logs.find(params[:id])
  end

  def fitness_log_params
    params.require(:fitness_log).permit(:logged_date, :workout_type, :duration_minutes, :calories_burned, :steps, :notes)
  end
end
