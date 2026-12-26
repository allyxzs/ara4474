require "spec"
require "../src/ara4474"

describe Ara4474 do
  it "identifies itself in three languages" do
    Ara4474.summary("en").should contain("ARA 4474")
    Ara4474.summary("pt").should contain("ARA 4474")
    Ara4474.summary("es").should contain("ARA 4474")
  end

  it "has ideas in EN, PT and ES" do
    Ara4474::IDEAS.size.should eq(4)
    Ara4474::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara4474.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara4474::Task.new("a", true), Ara4474::Task.new("b")]
    Ara4474.tasks_done(tasks).should eq(1)
    guests = [Ara4474::Guest.new("Ana", 1, true), Ara4474::Guest.new("Bob", 2)]
    Ara4474.confirmed_count(guests).should eq(1)
    Ara4474.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara4474.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara4474::Moment.new("20:00", "toast"), Ara4474::Moment.new("19:00", "arrival")]
    Ara4474.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara4474.search_ideas("", "en").size.should eq(4)
    Ara4474.privacy_note("en").should contain("device")
    Ara4474.privacy_note("pt").should contain("aparelho")
    Ara4474.privacy_note("es").should contain("dispositivo")
  end
end
