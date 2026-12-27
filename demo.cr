# Command-line demo for ARA 5257 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5257"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5257.summary(lang)
puts Ara5257.privacy_note(lang)
puts
puts "== Ideas =="
Ara5257::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5257.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5257.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5257.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5257::Task.new("venue", true), Ara5257::Task.new("cake")]
guests = [Ara5257::Guest.new("Ana", 1, true), Ara5257::Guest.new("Bob", 1)]
moments = [Ara5257::Moment.new("19:00", "arrival"), Ara5257::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5257.tasks_done(tasks)}/#{tasks.size} (#{Ara5257.progress(Ara5257.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5257.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5257.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5257.budget_share(195.5, guests.size)}"
puts Ara5257.retrospective(moments, lang)
puts Ara5257.welcome("Allyson", lang)
