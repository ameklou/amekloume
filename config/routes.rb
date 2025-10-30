Rails.application.routes.draw do



  get "/", to: redirect("/#{I18n.default_locale}")

  scope "(:locale)", locale: /en|fr/ , defaults: { locale: "en" } do
    get "/dashboard", to: "dashboard#index", as: "dashboard"

    scope "dashboard" do
      resources :notes

    end
    root "pages#index"
  end
end
