# frozen_string_literal: true

module Bills
  require 'zip'

  class UnzipXmlService < ApplicationService
    # Returns: [{ filename:, data: }]

    def initialize(zip_path)
      @zip_path = zip_path
    end

    def call
      extracted_files = []

      Zip::File.open(@zip_path) do |zip_file|
        zip_file.each do |file|
          next unless file.name.downcase.end_with?('.xml')

          extracted_files << {
            filename: file.name,
            data: file.get_input_stream.read
          }
        end
      end

      extracted_files
    rescue StandardError => e
      Rails.logger.error(e)
      raise "#{self.class} Error: Unzip error - #{e.message}"
    end
  end
end
