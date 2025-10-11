class DocumentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_document, only: [:show, :edit, :update, :destroy]
  
  def index
    @documents = current_user.documents.order(updated_at: :desc).page(params[:page])
  end

  def show
  end

  def new
    @document = current_user.documents.new
  end

  def create
    @document = current_user.documents.new(document_params)
    if @document.save
      redirect_to @document, notice: "Document created! 📄"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @document.update(document_params)
      redirect_to @document, notice: "Document saved! ✨"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @document.destroy
    redirect_to documents_path, notice: "Document deleted! 🗑️"
  end
  
  private
  
  def set_document
    @document = current_user.documents.find(params[:id])
  end
  
  def document_params
    params.require(:document).permit(:title, :content, :shared)
  end
end
