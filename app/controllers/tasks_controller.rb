class TasksController < ApplicationController
  before_action :set_task, only: [:show, :update, :destroy]

  def index
    render json: Todo.all  # Changed from Task to Todo
  end

  def show
    render json: @task
  end

  def create
    task = Todo.new(task_params)  # Changed from Task to Todo
    if task.save
      render json: task, status: :created
    else
      render json: task.errors, status: :unprocessable_entity
    end
  end

  def update
    if @task.update(task_params)
      render json: @task
    else
      render json: @task.errors, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    head :no_content
  end

  private

  def set_task
    @task = Todo.find(params[:id])  # Changed from Task to Todo
  end

  def task_params
    params.require(:task).permit(:title, :description, :completed)  # Added :description
  end
end