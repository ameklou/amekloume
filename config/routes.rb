Rails.application.routes.draw do
  resources :notes


  get "/", to: redirect("/#{I18n.default_locale}")

  scope "(:locale)", locale: /en|fr/ do
    get "/dashboard", to: "dashboard#index", as: "dashboard"

    scope "dashboard" do

    end
    root "pages#index"
  end
end
