# app/controllers/api/v1/greetings_controller.rb
module Api
  module V1
    class GreetingsController < ApplicationController
      def index
        # "Hello World" başlıklı ilk gönderiyi bul
        post = Post.find_by(title: 'Hello World')

        if post
          # Gönderi ve ilişkili verileriyle birlikte bir JSON yanıtı oluştur
          render json: {
            greeting_post: {
              title: post.title,
              content: post.content
            },
            author: {
              name: post.author.name,
              bio: post.author.bio
            },
            category: post.category.name,
            tags: post.tags.map(&:name), # Etiketlerin sadece isimlerini al
            comments: post.comments.map do |comment|
              {
                id: comment.id,
                content: comment.content
              }
            end
          }, status: :ok
        else
          render json: { error: 'Greeting post not found' }, status: :not_found
        end
      end
    end
  end
end 