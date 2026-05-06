class TasksController < ApplicationController
    def index
        @tasks = Task.all
    end

    def new
           
    end

    def create
      Task.create(name: params[:task][:name])
      redirect_to "/tasks"
    end

    def destroy
      tarea = Task.find(params[:id])
      tarea.destroy
      redirect_to "/tasks"
    end

    def edit 
      @task = Task.find(params[:id])   
    end

    def update
      @task = Task.find(params[:id])
      @task.update(name: params[:task][:name])
      redirect_to "/tasks"
    end

    def show
      @task = Task.find(params[:id])
    end
end