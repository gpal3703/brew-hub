class Brand < ApplicationRecord
  validates :name, uniqueness: :true
  validates :country_of_origin, presence: :true 
  
  # enum category: {
  #   beer: 0,
  #   wine: 1,
  #   spirits: 2,
  #   soft_drink: 3,
  #   juice: 4,
  # }
end
