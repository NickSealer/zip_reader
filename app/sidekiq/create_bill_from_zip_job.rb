# frozen_string_literal: true

class CreateBillFromZipJob
  include Sidekiq::Job

  sidekiq_options queue: 'bills', retry: 2

  def perform(user_id, zip_path)
    Rails.logger.info("Start processing file #{zip_path}")

    test_file = Rails.root.join('', 'ad086051923500625000312DF.zip')
    user = User.find(user_id)
    Bills::ProcessXmlService.call(user, test_file)
  rescue StandardError => e
    Rails.logger.error(e)
    raise "#{self.class} Error: #{e.message}"
  end
end
