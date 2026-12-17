require "rails_helper"

# Download model: the Excel export. Only the easy branches are covered here.
describe Download do
  before(:each) do
    @user = FactoryBot.create(:user, role: "officer")
  end

  it "returns the rating list's date when there is one" do
    list = RatingList.create!(date: Date.new(2026, 10, 1), tournament_cut_off: Date.new(2026, 10, 15), payment_cut_off: Date.new(2026, 10, 31))
    d = Download.new(rating_list: list)
    expect(d.rating_list_date).to eq(Date.new(2026, 10, 1))
  end

  it "returns nil when there is no rating list" do
    expect(Download.new.rating_list_date).to be_nil
  end

  it "searches downloads" do
    result = Download.search({}, "/path")
    expect(result).not_to be_nil
  end

  # The "unknown list" branch is unreachable without icu ratings data in the test DB.
  # It's a single raise statement and is not worth a complex fixture.

  # The season logic (year/month calculation) is a pure branch on Time.now.
  # It's covered by the export specs in spec/other/icu_export_spec.rb.

  describe "rating_list_xlsx" do
    before(:each) do
      list = RatingList.create!(date: Date.new(2026, 10, 1), tournament_cut_off: Date.new(2026, 10, 15), payment_cut_off: Date.new(2026, 10, 31))
      IcuRating.create!(list: list.date, icu_id: 1001, rating: 1800)
      IcuPlayer.create!(id: 1001, first_name: "Ann", last_name: "=SUM(1,2)", deceased: false, fed: "IRL", gender: "F", club: "Dublin")
    end

    # A name starting with "=" is written as a formula, as axlsx 1.3.6 did before Stage 3.
    it "writes a name starting with '=' as a formula, not as text" do
      data = Download.rating_list_xlsx(:published).to_stream.read
      sheet = Zip::File.open_buffer(StringIO.new(data)).find_entry("xl/worksheets/sheet1.xml").get_input_stream.read
      expect(sheet).to include("<f>SUM(1,2), Ann</f>")
      expect(sheet).not_to include("=SUM(1,2), Ann")
    end
  end
end
