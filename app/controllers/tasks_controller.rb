class TasksController < ApplicationController
  before_action :authenticate_user!
  before_action :set_task, only: [:show, :edit, :update, :destroy, :toggle_complete]
  
  def index
    @pending_tasks = current_user.tasks.where(completed: false).order(position: :asc, created_at: :desc)
    @completed_tasks = current_user.tasks.where(completed: true).order(updated_at: :desc).page(params[:page])
  end

  def show
  end

  def new
    @task = current_user.tasks.new
  end

  def create
    @task = current_user.tasks.new(task_params)
    if @task.save
      redirect_to tasks_path, notice: "Task created! ✅"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @task.update(task_params)
      redirect_to tasks_path, notice: "Task updated! 📝"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to tasks_path, notice: "Task deleted! 🗑️"
  end
  
  def toggle_complete
    @task.update(completed: !@task.completed)
    redirect_to tasks_path, notice: @task.completed? ? "Task completed! 🎉" : "Task reopened! 🔄"
  end
  
  private
  
  def set_task
    @task = current_user.tasks.find(params[:id])
  end
  
  def task_params
    params.require(:task).permit(:title, :description, :completed, :due_date, :priority, :position)
  end
end
