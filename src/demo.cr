# Command-line demo for ARA 5790 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5790"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5790.summary(lang)
puts Ara5790.privacy_note(lang)
puts
puts "== Ideas =="
Ara5790::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5790.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5790.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5790.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5790::Task.new("venue", true), Ara5790::Task.new("cake")]
guests = [Ara5790::Guest.new("Ana", 1, true), Ara5790::Guest.new("Bob", 1)]
moments = [Ara5790::Moment.new("19:00", "arrival"), Ara5790::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5790.tasks_done(tasks)}/#{tasks.size} (#{Ara5790.progress(Ara5790.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5790.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5790.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5790.budget_share(195.5, guests.size)}"
puts Ara5790.retrospective(moments, lang)
puts Ara5790.welcome("Allyson", lang)
