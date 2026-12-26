class ExpensesController < ApplicationController
  before_action :require_user
  before_action :set_expense, only: %i[update destroy]

  def index
    render json: @current_user.expenses.order(date: :desc, id: :desc)
  end

  def create
    expense = @current_user.expenses.new(expense_params)

    if expense.save
      render json: expense, status: :created
    else
      render_errors(expense)
    end
  end

  def update
    if @expense.update(expense_params)
      render json: @expense
    else
      render_errors(@expense)
    end
  end

  def destroy
    @expense.destroy
    head :no_content
  end

  private

  # Users can only reach their own expenses
  def set_expense
    @expense = @current_user.expenses.find(params[:id])
  end

  def expense_params
    params.permit(:title, :amount, :date)
  end
end
