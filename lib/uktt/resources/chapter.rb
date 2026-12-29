module Uktt
  class Chapter < Base
    RESOURCE_PATH = "chapters".freeze

    def goods_nomenclatures(chapter_id)
      fetch "goods_nomenclatures/chapter/#{escape_path_id(chapter_id)}.json"
    end

    def changes(chapter_id)
      fetch "#{RESOURCE_PATH}/#{escape_path_id(chapter_id)}/changes.json"
    end
  end
end
