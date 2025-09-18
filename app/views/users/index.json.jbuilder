json.array! @users do |user|
    json.id user.id
    json.first_name user.first_name
    json.last_name user.last_name
    json.age user.age
end

# json.array! @users, partial: 'users/user', as: :user