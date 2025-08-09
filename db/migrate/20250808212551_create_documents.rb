class CreateDocuments < ActiveRecord::Migration[8.0]
  def change
    create_table :documents do |t|
      t.jsonb :file_content, default: {}
      t.text :original_filename
      t.text :s3_file_link
      t.timestamps
    end
  end
end
