require_relative "boot"
require "rails/all"
 
Bundler.require(*Rails.groups)
 
module Condominio
  class Application < Rails::Application
    config.load_defaults 7.1
 
    # Diz ao Rails para usar o GoodJob para processar jobs em background.
    # O GoodJob vai usar o mesmo PostgreSQL configurado no database.yml.
    config.active_job.queue_adapter = :good_job
 
    # :async = GoodJob roda numa thread dentro do próprio processo Rails.
    # Não é necessário nenhum processo separado — tudo junto no "rails server".
    config.good_job.execution_mode = :async
 
    # Máximo de threads paralelas para processar jobs
    config.good_job.max_threads = 5
 
    config.i18n.default_locale = :"pt-BR"
  end
end