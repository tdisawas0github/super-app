class TransactionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_transaction, only: [:show, :edit, :update, :destroy]
  
  def index
    @transactions = current_user.transactions.order(transaction_date: :desc).page(params[:page])
    @total_income = current_user.transactions.where(transaction_type: 'income').sum(:amount)
    @total_expenses = current_user.transactions.where(transaction_type: 'expense').sum(:amount)
    @balance = @total_income - @total_expenses
    
    # Monthly breakdown
    @monthly_income = current_user.transactions.where(transaction_type: 'income', transaction_date: Time.current.beginning_of_month..Time.current.end_of_month).sum(:amount)
    @monthly_expenses = current_user.transactions.where(transaction_type: 'expense', transaction_date: Time.current.beginning_of_month..Time.current.end_of_month).sum(:amount)
  end

  def show
  end

  def new
    @transaction = current_user.transactions.new
  end

  def create
    @transaction = current_user.transactions.new(transaction_params)
    if @transaction.save
      redirect_to transactions_path, notice: "Transaction added! 💰"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @transaction.update(transaction_params)
      redirect_to @transaction, notice: "Transaction updated! ✨"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @transaction.destroy
    redirect_to transactions_path, notice: "Transaction deleted! 🗑️"
  end
  
  private
  
  def set_transaction
    @transaction = current_user.transactions.find(params[:id])
  end
  
  def transaction_params
    params.require(:transaction).permit(:title, :description, :amount, :category, :transaction_type, :transaction_date)
  end
end
