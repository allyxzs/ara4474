# Command-line demo for ARA 4474 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4474"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4474.summary(lang)
puts Ara4474.privacy_note(lang)
puts
puts "== Ideas =="
Ara4474::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4474.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4474.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4474.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4474::Task.new("venue", true), Ara4474::Task.new("cake")]
guests = [Ara4474::Guest.new("Ana", 1, true), Ara4474::Guest.new("Bob", 1)]
moments = [Ara4474::Moment.new("19:00", "arrival"), Ara4474::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4474.tasks_done(tasks)}/#{tasks.size} (#{Ara4474.progress(Ara4474.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4474.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4474.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4474.budget_share(195.5, guests.size)}"
puts Ara4474.retrospective(moments, lang)
puts Ara4474.welcome("Allyson", lang)
