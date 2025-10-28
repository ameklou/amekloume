Rails.application.routes.draw do

  get "/", to: redirect("/#{I18n.default_locale}")

  scope "(:locale)", locale: /en|fr/ do
    root "pages#index"
  end
end
