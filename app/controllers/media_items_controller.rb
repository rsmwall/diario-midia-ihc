class MediaItemsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_media_item, only: [:show, :edit, :update, :destroy, :mark_as_watched]

  def index
    @media_items = current_user.media_items.order(created_at: :desc)
    @total_movies = @media_items.where(media_type: "Filme", status: ["Já Consumido", "Consumindo"]).count
    @total_series = @media_items.where(media_type: "Série", status: ["Já Consumido", "Consumindo"]).count
    @avg_rating = @media_items.where.not(rating: nil).average(:rating).to_f.round(1)
  end

  def show
  end

  def new
    @media_item = current_user.media_items.build
    
    if params[:title].present?
      @media_item.title = params[:title]
      @media_item.poster_url = params[:poster_url]
      @media_item.media_type = params[:media_type] || "Filme"
      
      # NOVOS CAMPOS
      @media_item.overview = params[:overview]
      @media_item.release_date = params[:release_date]
      @media_item.backdrop_url = params[:backdrop_url]
    end
  end

  def create
    @media_item = current_user.media_items.build(media_item_params)
    if @media_item.save
      redirect_to media_items_path, notice: "Mídia adicionada com sucesso!"
    else
      render :new
    end
  end

  def mark_as_watched
    # ... (Mantenha igual) ...
    if @media_item.update(status: "Já Consumido")
      redirect_to media_items_path, notice: "#{@media_item.title} marcado como assistido!"
    else
      redirect_to media_items_path, alert: "Erro ao atualizar status."
    end
  end

  def edit
  end

  def update
    if @media_item.update(media_item_params)
      redirect_to media_item_path(@media_item), notice: "Item atualizado com sucesso."
    else
      render :edit
    end
  end

  def destroy
    @media_item.destroy
    redirect_to media_items_path, notice: "Item removido."
  end

  private

  def set_media_item
    @media_item = current_user.media_items.find(params[:id])
  end

  def media_item_params
    params.require(:media_item).permit(:title, :media_type, :status, :rating, :notes, :poster_url, :overview, :release_date, :backdrop_url)
  end
end