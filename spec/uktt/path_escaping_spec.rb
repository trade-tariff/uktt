RSpec.describe "ID escaping in resource paths" do
  let(:http) { instance_double(Uktt::Http, retrieve: {}) }

  # Each row: resource class, method, expected path with "{id}" for the encoded ID.
  [
    [Uktt::Commodity, :retrieve, "commodities/{id}.json"],
    [Uktt::Commodity, :changes, "commodities/{id}/changes.json"],
    [Uktt::Heading, :retrieve, "headings/{id}.json"],
    [Uktt::Heading, :changes, "headings/{id}/changes.json"],
    [Uktt::Heading, :goods_nomenclatures, "goods_nomenclatures/heading/{id}.json"],
    [Uktt::Chapter, :retrieve, "chapters/{id}.json"],
    [Uktt::Chapter, :changes, "chapters/{id}/changes.json"],
    [Uktt::Chapter, :goods_nomenclatures, "goods_nomenclatures/chapter/{id}.json"],
    [Uktt::Section, :retrieve, "sections/{id}.json"],
    [Uktt::Section, :goods_nomenclatures, "goods_nomenclatures/section/{id}.json"],
  ].each do |resource_class, method_name, expected_path|
    describe "#{resource_class}##{method_name}" do
      subject(:resource) { resource_class.new(http) }

      it "keeps an ID with path characters encoded under the resource path" do
        resource.public_send(method_name, "../admin/x?y=1#z")

        expected = expected_path.sub("{id}", "..%2Fadmin%2Fx%3Fy%3D1%23z")
        expect(http).to have_received(:retrieve).with(expected, any_args)
      end

      it "does not change an ID that is already valid" do
        resource.public_send(method_name, "0101210000")

        expect(http).to have_received(:retrieve).with(expected_path.sub("{id}", "0101210000"), any_args)
      end

      [".", "..", "..."].each do |id|
        it "raises ArgumentError without a request for the ID #{id.inspect}" do
          expect { resource.public_send(method_name, id) }.to raise_error(ArgumentError)
          expect(http).not_to have_received(:retrieve)
        end
      end
    end
  end
end
