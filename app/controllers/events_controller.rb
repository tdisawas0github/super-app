class EventsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event, only: [:show, :edit, :update, :destroy]
  
  def index
    @events = current_user.events.order(start_time: :asc)
    @upcoming_events = @events.where("start_time >= ?", Time.current).limit(10)
    @past_events = @events.where("start_time < ?", Time.current).order(start_time: :desc).page(params[:page])
  end

  def show
  end

  def new
    @event = current_user.events.new
  end

  def create
    @event = current_user.events.new(event_params)
    if @event.save
      redirect_to events_path, notice: "Event created! 📅"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @event.update(event_params)
      redirect_to @event, notice: "Event updated! ✨"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to events_path, notice: "Event deleted! 🗑️"
  end
  
  private
  
  def set_event
    @event = current_user.events.find(params[:id])
  end
  
  def event_params
    params.require(:event).permit(:title, :description, :start_time, :end_time, :location, :color, :all_day)
  end
end
