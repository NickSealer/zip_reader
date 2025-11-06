# frozen_string_literal: true

Rails.application.routes.draw do
  require 'sidekiq/web'
  mount LetterOpenerWeb::Engine, at: '/letter_opener' if Rails.env.development?
  mount Sidekiq::Web => '/sidekiq'

  namespace :api do
    namespace :v1 do
      mount_devise_token_auth_for 'User', at: 'auth', controllers: {
        registrations: 'api/v1/registrations'
      }

      controller :users do
        get :profile
      end

      controller :dashboard do
        get :dashboard
      end

      resources :bills, only: %i[create index show]
    end
  end
end

# == Route Map
#
#                                   Prefix Verb   URI Pattern                                                                                       Controller#Action
#                        letter_opener_web        /letter_opener                                                                                    LetterOpenerWeb::Engine
#                  new_api_v1_user_session GET    /api/v1/auth/sign_in(.:format)                                                                    devise_token_auth/sessions#new
#                      api_v1_user_session POST   /api/v1/auth/sign_in(.:format)                                                                    devise_token_auth/sessions#create
#              destroy_api_v1_user_session DELETE /api/v1/auth/sign_out(.:format)                                                                   devise_token_auth/sessions#destroy
#                 new_api_v1_user_password GET    /api/v1/auth/password/new(.:format)                                                               devise_token_auth/passwords#new
#                edit_api_v1_user_password GET    /api/v1/auth/password/edit(.:format)                                                              devise_token_auth/passwords#edit
#                     api_v1_user_password PATCH  /api/v1/auth/password(.:format)                                                                   devise_token_auth/passwords#update
#                                          PUT    /api/v1/auth/password(.:format)                                                                   devise_token_auth/passwords#update
#                                          POST   /api/v1/auth/password(.:format)                                                                   devise_token_auth/passwords#create
#          cancel_api_v1_user_registration GET    /api/v1/auth/cancel(.:format)                                                                     api/v1/registrations#cancel
#             new_api_v1_user_registration GET    /api/v1/auth/sign_up(.:format)                                                                    api/v1/registrations#new
#            edit_api_v1_user_registration GET    /api/v1/auth/edit(.:format)                                                                       api/v1/registrations#edit
#                 api_v1_user_registration PATCH  /api/v1/auth(.:format)                                                                            api/v1/registrations#update
#                                          PUT    /api/v1/auth(.:format)                                                                            api/v1/registrations#update
#                                          DELETE /api/v1/auth(.:format)                                                                            api/v1/registrations#destroy
#                                          POST   /api/v1/auth(.:format)                                                                            api/v1/registrations#create
#             new_api_v1_user_confirmation GET    /api/v1/auth/confirmation/new(.:format)                                                           devise_token_auth/confirmations#new
#                 api_v1_user_confirmation GET    /api/v1/auth/confirmation(.:format)                                                               devise_token_auth/confirmations#show
#                                          POST   /api/v1/auth/confirmation(.:format)                                                               devise_token_auth/confirmations#create
#               api_v1_auth_validate_token GET    /api/v1/auth/validate_token(.:format)                                                             devise_token_auth/token_validations#validate_token
#                           api_v1_profile GET    /api/v1/profile(.:format)                                                                         api/v1/users#profile
#                         api_v1_dashboard GET    /api/v1/dashboard(.:format)                                                                       api/v1/dashboard#dashboard
#                             api_v1_bills POST   /api/v1/bills(.:format)                                                                           api/v1/bills#create
#         turbo_recede_historical_location GET    /recede_historical_location(.:format)                                                             turbo/native/navigation#recede
#         turbo_resume_historical_location GET    /resume_historical_location(.:format)                                                             turbo/native/navigation#resume
#        turbo_refresh_historical_location GET    /refresh_historical_location(.:format)                                                            turbo/native/navigation#refresh
#            rails_postmark_inbound_emails POST   /rails/action_mailbox/postmark/inbound_emails(.:format)                                           action_mailbox/ingresses/postmark/inbound_emails#create
#               rails_relay_inbound_emails POST   /rails/action_mailbox/relay/inbound_emails(.:format)                                              action_mailbox/ingresses/relay/inbound_emails#create
#            rails_sendgrid_inbound_emails POST   /rails/action_mailbox/sendgrid/inbound_emails(.:format)                                           action_mailbox/ingresses/sendgrid/inbound_emails#create
#      rails_mandrill_inbound_health_check GET    /rails/action_mailbox/mandrill/inbound_emails(.:format)                                           action_mailbox/ingresses/mandrill/inbound_emails#health_check
#            rails_mandrill_inbound_emails POST   /rails/action_mailbox/mandrill/inbound_emails(.:format)                                           action_mailbox/ingresses/mandrill/inbound_emails#create
#             rails_mailgun_inbound_emails POST   /rails/action_mailbox/mailgun/inbound_emails/mime(.:format)                                       action_mailbox/ingresses/mailgun/inbound_emails#create
#           rails_conductor_inbound_emails GET    /rails/conductor/action_mailbox/inbound_emails(.:format)                                          rails/conductor/action_mailbox/inbound_emails#index
#                                          POST   /rails/conductor/action_mailbox/inbound_emails(.:format)                                          rails/conductor/action_mailbox/inbound_emails#create
#        new_rails_conductor_inbound_email GET    /rails/conductor/action_mailbox/inbound_emails/new(.:format)                                      rails/conductor/action_mailbox/inbound_emails#new
#            rails_conductor_inbound_email GET    /rails/conductor/action_mailbox/inbound_emails/:id(.:format)                                      rails/conductor/action_mailbox/inbound_emails#show
# new_rails_conductor_inbound_email_source GET    /rails/conductor/action_mailbox/inbound_emails/sources/new(.:format)                              rails/conductor/action_mailbox/inbound_emails/sources#new
#    rails_conductor_inbound_email_sources POST   /rails/conductor/action_mailbox/inbound_emails/sources(.:format)                                  rails/conductor/action_mailbox/inbound_emails/sources#create
#    rails_conductor_inbound_email_reroute POST   /rails/conductor/action_mailbox/:inbound_email_id/reroute(.:format)                               rails/conductor/action_mailbox/reroutes#create
# rails_conductor_inbound_email_incinerate POST   /rails/conductor/action_mailbox/:inbound_email_id/incinerate(.:format)                            rails/conductor/action_mailbox/incinerates#create
#                       rails_service_blob GET    /rails/active_storage/blobs/redirect/:signed_id/*filename(.:format)                               active_storage/blobs/redirect#show
#                 rails_service_blob_proxy GET    /rails/active_storage/blobs/proxy/:signed_id/*filename(.:format)                                  active_storage/blobs/proxy#show
#                                          GET    /rails/active_storage/blobs/:signed_id/*filename(.:format)                                        active_storage/blobs/redirect#show
#                rails_blob_representation GET    /rails/active_storage/representations/redirect/:signed_blob_id/:variation_key/*filename(.:format) active_storage/representations/redirect#show
#          rails_blob_representation_proxy GET    /rails/active_storage/representations/proxy/:signed_blob_id/:variation_key/*filename(.:format)    active_storage/representations/proxy#show
#                                          GET    /rails/active_storage/representations/:signed_blob_id/:variation_key/*filename(.:format)          active_storage/representations/redirect#show
#                       rails_disk_service GET    /rails/active_storage/disk/:encoded_key/*filename(.:format)                                       active_storage/disk#show
#                update_rails_disk_service PUT    /rails/active_storage/disk/:encoded_token(.:format)                                               active_storage/disk#update
#                     rails_direct_uploads POST   /rails/active_storage/direct_uploads(.:format)                                                    active_storage/direct_uploads#create
#
# Routes for LetterOpenerWeb::Engine:
#       letters GET  /                                letter_opener_web/letters#index
# clear_letters POST /clear(.:format)                 letter_opener_web/letters#clear
#        letter GET  /:id(/:style)(.:format)          letter_opener_web/letters#show
# delete_letter POST /:id/delete(.:format)            letter_opener_web/letters#destroy
#               GET  /:id/attachments/:file(.:format) letter_opener_web/letters#attachment {:file=>/[^\/]+/}
