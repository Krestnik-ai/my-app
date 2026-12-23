# Добавляет alarm.wav в ресурсы iOS-приложения (иначе звук не попадёт в сборку)
require 'xcodeproj'
project = Xcodeproj::Project.open('ios/App/App.xcodeproj')
target = project.targets.find { |t| t.name == 'App' }
group = project.main_group['App']
ref = group.new_file('alarm.wav')
target.resources_build_phase.add_file_reference(ref)
project.save
puts 'alarm.wav added'
