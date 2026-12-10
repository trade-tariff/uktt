module Uktt
  class Section < Base
    RESOURCE_PATH = "sections".freeze

    def goods_nomenclatures(section_id)
      fetch "goods_nomenclatures/section/#{escape_path_id(section_id)}.json"
    end
  end
end
