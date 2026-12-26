# Command-line demo for ARA 4328 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4328"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4328.summary(lang)
puts Ara4328.privacy_note(lang)
puts
puts "== Ideas =="
Ara4328::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4328.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4328.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4328.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4328::Task.new("venue", true), Ara4328::Task.new("cake")]
guests = [Ara4328::Guest.new("Ana", 1, true), Ara4328::Guest.new("Bob", 1)]
moments = [Ara4328::Moment.new("19:00", "arrival"), Ara4328::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4328.tasks_done(tasks)}/#{tasks.size} (#{Ara4328.progress(Ara4328.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4328.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4328.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4328.budget_share(195.5, guests.size)}"
puts Ara4328.retrospective(moments, lang)
puts Ara4328.welcome("Allyson", lang)
