# Command-line demo for ARA 5368 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5368"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5368.summary(lang)
puts Ara5368.privacy_note(lang)
puts
puts "== Ideas =="
Ara5368::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5368.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5368.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5368.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5368::Task.new("venue", true), Ara5368::Task.new("cake")]
guests = [Ara5368::Guest.new("Ana", 1, true), Ara5368::Guest.new("Bob", 1)]
moments = [Ara5368::Moment.new("19:00", "arrival"), Ara5368::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5368.tasks_done(tasks)}/#{tasks.size} (#{Ara5368.progress(Ara5368.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5368.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5368.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5368.budget_share(195.5, guests.size)}"
puts Ara5368.retrospective(moments, lang)
puts Ara5368.welcome("Allyson", lang)
