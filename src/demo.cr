# Command-line demo for ARA 4097 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4097"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4097.summary(lang)
puts Ara4097.privacy_note(lang)
puts
puts "== Ideas =="
Ara4097::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4097.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4097.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4097.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4097::Task.new("venue", true), Ara4097::Task.new("cake")]
guests = [Ara4097::Guest.new("Ana", 1, true), Ara4097::Guest.new("Bob", 1)]
moments = [Ara4097::Moment.new("19:00", "arrival"), Ara4097::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4097.tasks_done(tasks)}/#{tasks.size} (#{Ara4097.progress(Ara4097.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4097.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4097.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4097.budget_share(195.5, guests.size)}"
puts Ara4097.retrospective(moments, lang)
puts Ara4097.welcome("Allyson", lang)
