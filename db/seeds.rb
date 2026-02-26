puts "Cleaning DB..."
User.destroy_all


puts "Seeding..."
user = User.new({
  email:"test@test.com",
  password: "123456"
})
user.save!
puts "User Created"
ui_component = UiComponent.new({
  user_id: user.id,
  name: "New Component",
  html: "No HTML Yet",
  css: "No CSS Yet",
  framework: "bootstrap",
  styling: "scss"
})
ui_component.save!
puts "UI Component Created"
# message = Message.new({
#   user_id: user.id,
#   ui_component_id: ui_component.id,
#   content: "Message Test Content",
#   framework: "bootstrap",
#   styling: "SCSS"
# })
# message.save!
# puts "Message Created"


puts "Seeding Complete"