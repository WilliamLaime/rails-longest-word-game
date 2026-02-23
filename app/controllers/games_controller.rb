require "open-uri"

class GamesController < ApplicationController
  def new
      @letters = 10.times.map{ ('a'..'z').to_a[rand(26)] }
  end
  # def score
  #   letters = params[:letters].split
  #   check_if_is_including?
  #   if params[:score].include?("#{letters}")
  #     @score = "Sorry but #{params[:score]} can't be built our of #{letters.join(", ")}"
  #   else
  #   end
  # end

  # def check_if_is_including?
  #   debugger
  #   letters = params[:score].chars
  #   letters.each do |letter|
  #   check = params[:letters].split.include?(letter)
  #     if check == true
  #       return "Bonjour"
  #     end
  #   end
  # end
  #
  def score
    letters = params[:letters].split
    scores = params[:score].chars
    result = scores.all? { |letter| scores.count(letter) <= letters.count(letter) }
    if result == false
      @answer = "Sorry but #{params[:score]} can't be built our of #{letters.join(", ")}"
    else
      url = "https://dictionary.lewagon.com/#{params[:score]}"
      dictionnary_serialized = URI.parse(url).read
      dictionnary = JSON.parse(dictionnary_serialized)
      if dictionnary["found"] == true
        @answer = "Congratulations! #{params[:score]} is a valid English word!"
      else
        @answer = "Sorry but #{params[:score]} does not seem to be a valid English word..."
      end
    end
  end
end
