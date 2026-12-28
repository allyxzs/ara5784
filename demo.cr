# Command-line demo for ARA 5784 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5784"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5784.summary(lang)
puts Ara5784.privacy_note(lang)
puts
puts "== Ideas =="
Ara5784::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5784.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5784.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5784.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5784::Task.new("venue", true), Ara5784::Task.new("cake")]
guests = [Ara5784::Guest.new("Ana", 1, true), Ara5784::Guest.new("Bob", 1)]
moments = [Ara5784::Moment.new("19:00", "arrival"), Ara5784::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5784.tasks_done(tasks)}/#{tasks.size} (#{Ara5784.progress(Ara5784.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5784.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5784.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5784.budget_share(195.5, guests.size)}"
puts Ara5784.retrospective(moments, lang)
puts Ara5784.welcome("Allyson", lang)
