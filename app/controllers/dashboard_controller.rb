class DashboardController < ApplicationController
  before_action :authenticate_user!, except: [:index]
  
  def index
    if user_signed_in?
      # Get recent items from each feature
      @recent_notes = current_user.notes.order(updated_at: :desc).limit(5)
      @recent_documents = current_user.documents.order(updated_at: :desc).limit(5)
      @recent_tasks = current_user.tasks.where(completed: false).order(created_at: :desc).limit(5)
      @upcoming_events = current_user.events.where("start_time >= ?", Time.current).order(start_time: :asc).limit(5)
      @recent_transactions = current_user.transactions.order(transaction_date: :desc).limit(5)
      
      # Stats
      @total_notes = current_user.notes.count
      @total_documents = current_user.documents.count
      @total_tasks = current_user.tasks.count
      @completed_tasks = current_user.tasks.where(completed: true).count
      @total_events = current_user.events.count
      
      # Finance stats
      @total_income = current_user.transactions.where(transaction_type: 'income').sum(:amount)
      @total_expenses = current_user.transactions.where(transaction_type: 'expense').sum(:amount)
      @balance = @total_income - @total_expenses
    end
  end
end
