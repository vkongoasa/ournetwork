class DashboardController < ApplicationController
  def index
    today = Date.current

    @today_fitness  = current_user.fitness_logs.for_date(today)
    @today_food     = current_user.food_logs.for_date(today)
    @today_sleep    = current_user.sleep_logs.for_date(today).first

    @week_fitness   = current_user.fitness_logs.this_week
    @week_food      = current_user.food_logs.this_week
    @week_sleep     = current_user.sleep_logs.this_week

    @active_goals   = current_user.goals.active
    @fitness_goals  = @active_goals.by_category('fitness')
    @food_goals     = @active_goals.by_category('food')
    @sleep_goals    = @active_goals.by_category('sleep')

    @today_calories    = @today_food.sum(:calories)
    @week_workout_mins = @week_fitness.sum(:duration_minutes)
    @avg_sleep_hours   = @week_sleep.average(:duration_hours)&.round(1)
    @avg_sleep_quality = @week_sleep.average(:quality)&.round(1)
  end
end
