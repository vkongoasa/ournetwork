class SleepLogsController < ApplicationController
  before_action :set_log, only: [:edit, :update, :destroy]

  def index
    @logs = current_user.sleep_logs.recent.limit(30)
  end

  def new
    @sleep_log = current_user.sleep_logs.new(logged_date: Date.current)
  end

  def create
    @sleep_log = current_user.sleep_logs.new(sleep_log_params)
    if @sleep_log.save
      redirect_to dashboard_path, notice: 'Sleep logged!'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @sleep_log.update(sleep_log_params)
      redirect_to sleep_logs_path, notice: 'Sleep updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @sleep_log.destroy
    redirect_to sleep_logs_path, notice: 'Entry removed.'
  end

  private

  def set_log
    @sleep_log = current_user.sleep_logs.find(params[:id])
  end

  def sleep_log_params
    params.require(:sleep_log).permit(:logged_date, :bedtime, :wake_time, :duration_hours, :quality, :notes)
  end
end
