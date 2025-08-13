class Document < ApplicationRecord

    def self.search_by_column_name_and_value(column_name, column_value)
        Document.where(
            "file_content -> 'content' @> ?", [ { column_name => column_value } ].to_json 
        ).pluck(:original_filename)
    end

    def self.search_by_column_value(column_value)
        Document.where(
            "EXISTS(
                SELECT 1
                FROM jsonb_each_text(file_content) as kv
                WHERE kv.value ILIKE ?
            )",
            "%#{column_value}%"
        ).pluck(:original_filename)
    end
end