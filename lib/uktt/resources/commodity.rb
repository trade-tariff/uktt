module Uktt
  class Commodity < Base
    RESOURCE_PATH = "commodities".freeze

    def changes(commodity_id)
      fetch "#{RESOURCE_PATH}/#{escape_path_id(commodity_id)}/changes.json"
    end
  end
end
