FactoryBot.define do
  factory :spree_brand, class: 'Spree::Brand' do
    sequence(:name) { |n| "Brand #{n}" }

    trait :with_description do
      description { '<div> A great brand for <strong>quality products</strong></div>' }
    end

    trait :with_logo do
      after(:create) do |brand|
        brand.logo.attach(
          io: File.new(Rails.root.join('spec', 'fixtures', 'files', 'logo.png')),
          filename: 'Logo.png'
        )
      end
    end

    trait :with_products do
      transient do
        products_count { 3 }
        store { nil }
      end

      after(:create) do |brand, evaluator|
        store = evaluator.store || create(:store)
        create_list(:product, evaluator.products_count, brand: brand, stores: [ store ])
      end
    end
  end

  factory :brand, parent: :spree_brand
end
