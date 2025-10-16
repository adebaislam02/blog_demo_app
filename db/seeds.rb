# Clear existing data
Article.destroy_all

puts "Creating sample articles..."

Article.create([
                 {
                   title: "Getting Started with Ruby on Rails",
                   body: "Ruby on Rails is a powerful web application framework that makes it easy to build robust applications quickly. In this article, we'll explore the fundamentals of Rails and understand why it's such a popular choice among developers. Rails follows the Model-View-Controller (MVC) pattern, which helps organize your code in a logical and maintainable way.",
                   author: "Adeba Islam",
                   published: true
                 },
                 {
                   title: "Understanding MVC Architecture",
                   body: "The Model-View-Controller pattern is at the heart of Rails applications. The Model handles data and business logic, connecting to your database through Active Record. The View is responsible for presenting data to users, typically using HTML and embedded Ruby. The Controller acts as the coordinator, receiving requests, interacting with models, and rendering the appropriate views.",
                   author: "Oishy Akhand",
                   published: true
                 },
                 {
                   title: "Active Record: Rails ORM",
                   body: "Active Record is Rails' Object-Relational Mapping (ORM) system. It allows you to interact with your database using Ruby code instead of writing SQL queries. Active Record provides methods for creating, reading, updating, and deleting records, along with powerful features like validations, associations, and callbacks.",
                   author: "Barsha apu",
                   published: true
                 },
                 {
                   title: "RESTful Routing in Rails",
                   body: "Rails encourages RESTful design for your applications. RESTful routing maps HTTP verbs (GET, POST, PUT, DELETE) to controller actions in a standardized way. This makes your application's API predictable and easy to understand. The resources method in routes.rb automatically creates all seven RESTful routes for a given resource.",
                   author: "Fahim bhai",
                   published: true
                 },
                 {
                   title: "Draft: Upcoming Features",
                   body: "This is a draft article about upcoming features we're planning to add to our blog platform. Stay tuned for more information!",
                   author: "Saleh bhai",
                   published: false
                 }
               ])

first_article = Article.first
if first_article
  first_article.comments.create([
                                  { body: "Great article! Really helped me understand MVC." },
                                  { body: "Thanks for sharing this. Looking forward to more posts!" },
                                  { body: "Clear explanation. The examples were very helpful." }
                                ])
end

second_article = Article.second
if second_article
  second_article.comments.create([
                                   { body: "This clarified so much for me. Thank you!" },
                                   { body: "Well written and easy to follow." }
                                 ])
end
