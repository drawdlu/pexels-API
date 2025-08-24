class StaticPagesController < ApplicationController
  def index
    unless params["collection_id"].nil?
      client = Pexels::Client.new(ENV["PEXELS_API_KEY"])

      begin
        collection_id = params["collection_id"]
        @gallery = client.collections[collection_id].media
      rescue
        flash[:alert] = "Collection not found / Unauthorized"
        redirect_to root_path
      end

    end
  end
end
