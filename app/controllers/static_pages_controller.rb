class StaticPagesController < ApplicationController
  def index
    unless params["collection_id"].nil?
      client = Pexels::Client.new(ENV["PEXELS_API_KEY"])
      collection_id = params["collection_id"]
      @gallery = client.collections[collection_id].media
    end
  end
end
