# Command-line demo for ARA 5422 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5422"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5422.summary(lang)
puts Ara5422.privacy_note(lang)
puts
puts "== Ideas =="
Ara5422::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5422.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5422.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5422.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5422::Task.new("venue", true), Ara5422::Task.new("cake")]
guests = [Ara5422::Guest.new("Ana", 1, true), Ara5422::Guest.new("Bob", 1)]
moments = [Ara5422::Moment.new("19:00", "arrival"), Ara5422::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5422.tasks_done(tasks)}/#{tasks.size} (#{Ara5422.progress(Ara5422.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5422.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5422.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5422.budget_share(195.5, guests.size)}"
puts Ara5422.retrospective(moments, lang)
puts Ara5422.welcome("Allyson", lang)
