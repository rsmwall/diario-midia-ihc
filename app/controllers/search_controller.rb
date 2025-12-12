require 'httparty'

class SearchController < ApplicationController

  def index
  end

  def results
    @query = params[:query]
    
    api_key = ENV['TMDB_API_KEY']
    
    language = "pt-BR"

    if @query.present? && api_key.present?
      url = "https://api.themoviedb.org/3/search/multi?api_key=#{api_key}&query=#{@query}&language=#{language}"
      
      response = HTTParty.get(url)
      
      if response.success?
        results = response.parsed_response
        
        if results && results["results"]
          @media_list = results["results"].select { |item| ["movie", "tv"].include?(item["media_type"]) }
        else
           @media_list = []
        end
      else
        @media_list = []
        flash.now[:alert] = "Erro ao conectar com o serviço de filmes. Verifique a chave da API."
      end
    else
      @media_list = []
      if @query.present? && api_key.blank?
        flash.now[:alert] = "Chave da API não configurada."
      end
    end
  end
end