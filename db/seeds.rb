# db/seeds.rb

# Önceki verileri temizle
PostTag.destroy_all
Comment.destroy_all
Post.destroy_all
Author.destroy_all
Category.destroy_all
Tag.destroy_all

# Verileri oluştur
author = Author.create!(name: 'Gemini', bio: 'A helpful AI assistant by Google.')
category = Category.create!(name: 'Greetings')
tag1 = Tag.create!(name: 'ruby')
tag2 = Tag.create!(name: 'rails')

post = Post.create!(
  title: 'Hello World',
  content: 'This is my first post in a Ruby on Rails API!',
  author: author,
  category: category
)

post.tags << [tag1, tag2]

Comment.create!(content: 'Welcome to the world of Rails APIs!', post: post)

puts "Database has been seeded!" 