# Create admin user
admin_user = User.find_or_create_by!(email: "admin@example.com") do |user|
  user.username = "admin"
  user.password = "password123"
  user.password_confirmation = "password123"
  user.admin = true
end
puts "Created admin user: @#{admin_user.username}"

# Create regular user
regular_user = User.find_or_create_by!(email: "user@example.com") do |user|
  user.username = "john_doe"
  user.password = "password123"
  user.password_confirmation = "password123"
  user.admin = false
end
puts "Created regular user: @#{regular_user.username}"

# Create sample articles
if Article.count < 3
  article1 = Article.find_or_create_by!(title: "Getting Started with Rails") do |article|
    article.content = "Rails is a powerful framework for building web applications. In this guide, we'll explore the fundamentals of Rails development and best practices."
    article.user = admin_user
  end
  puts "Created article: #{article1.title}"

  article2 = Article.find_or_create_by!(title: "Building APIs with Rails") do |article|
    article.content = "Learn how to build robust and scalable APIs using Ruby on Rails. We'll cover REST principles, authentication, and documentation."
    article.user = regular_user
  end
  puts "Created article: #{article2.title}"
end

puts "Seed data loaded successfully!"
puts "Admin credentials: email=admin@example.com, password=password123"
puts "User credentials: email=user@example.com, password=password123"
