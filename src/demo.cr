# Command-line demo for ARA 5601 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5601"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5601.summary(lang)
puts Ara5601.privacy_note(lang)
puts
puts "== Ideas =="
Ara5601::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5601.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5601.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5601.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5601::Task.new("venue", true), Ara5601::Task.new("cake")]
guests = [Ara5601::Guest.new("Ana", 1, true), Ara5601::Guest.new("Bob", 1)]
moments = [Ara5601::Moment.new("19:00", "arrival"), Ara5601::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5601.tasks_done(tasks)}/#{tasks.size} (#{Ara5601.progress(Ara5601.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5601.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5601.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5601.budget_share(195.5, guests.size)}"
puts Ara5601.retrospective(moments, lang)
puts Ara5601.welcome("Allyson", lang)
