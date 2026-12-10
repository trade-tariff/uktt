require "erb"

class Base
  attr_accessor :response

  def initialize(http)
    @http = http
  end

  def retrieve(id, query_config = {})
    fetch "#{self.class::RESOURCE_PATH}/#{escape_path_id(id)}.json", query_config
  end

  def retrieve_all(query_config = {})
    fetch "#{self.class::RESOURCE_PATH}.json", query_config
  end

protected

  attr_reader :http

  def fetch(resource, query_config = {})
    @response = http.retrieve(resource, query_config)
  end

  # Encode an ID so it stays one path segment. Callers can pass IDs from
  # user input, which can contain "/", "?" or "#". url_encode does not
  # change ".", and Faraday resolves "." and ".." segments, so we refuse
  # a dots-only ID.
  def escape_path_id(id)
    id = id.to_s
    raise ArgumentError, "Invalid resource id #{id.inspect}" if id.match?(/\A\.+\z/)

    ERB::Util.url_encode(id)
  end
end
