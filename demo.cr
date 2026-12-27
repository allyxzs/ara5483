# Command-line demo for ARA 5483 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5483"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5483.summary(lang)
puts Ara5483.privacy_note(lang)
puts
puts "== Ideas =="
Ara5483::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5483.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5483.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5483.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5483::Task.new("venue", true), Ara5483::Task.new("cake")]
guests = [Ara5483::Guest.new("Ana", 1, true), Ara5483::Guest.new("Bob", 1)]
moments = [Ara5483::Moment.new("19:00", "arrival"), Ara5483::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5483.tasks_done(tasks)}/#{tasks.size} (#{Ara5483.progress(Ara5483.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5483.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5483.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5483.budget_share(195.5, guests.size)}"
puts Ara5483.retrospective(moments, lang)
puts Ara5483.welcome("Allyson", lang)
