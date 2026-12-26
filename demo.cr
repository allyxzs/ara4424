# Command-line demo for ARA 4424 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4424"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4424.summary(lang)
puts Ara4424.privacy_note(lang)
puts
puts "== Ideas =="
Ara4424::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4424.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4424.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4424.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4424::Task.new("venue", true), Ara4424::Task.new("cake")]
guests = [Ara4424::Guest.new("Ana", 1, true), Ara4424::Guest.new("Bob", 1)]
moments = [Ara4424::Moment.new("19:00", "arrival"), Ara4424::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4424.tasks_done(tasks)}/#{tasks.size} (#{Ara4424.progress(Ara4424.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4424.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4424.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4424.budget_share(195.5, guests.size)}"
puts Ara4424.retrospective(moments, lang)
puts Ara4424.welcome("Allyson", lang)
