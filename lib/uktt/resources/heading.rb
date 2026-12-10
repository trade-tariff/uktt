module Uktt
  class Heading < Base
    RESOURCE_PATH = "headings".freeze

    def changes(heading_id)
      fetch "#{RESOURCE_PATH}/#{escape_path_id(heading_id)}/changes.json"
    end

    def goods_nomenclatures(heading_id)
      fetch "goods_nomenclatures/heading/#{escape_path_id(heading_id)}.json"
    end
  end
end
