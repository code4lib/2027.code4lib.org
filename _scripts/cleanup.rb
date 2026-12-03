#!/usr/bin/env ruby

require "active_support/all"

# copy keynote speakers' info to past-keynotes.yml
if File.exist?('_data/speakers.yml')
  speakers = YAML.load_file('_data/speakers.yml')
  past_keynotes = YAML.load_file('_data/past-keynotes.yml')
  speakers.select { |s| s['keynote'] == true }.each do |s|
    s.delete('keynote') # remove keynote flag
    s['year'] = Time.now.year
    past_keynotes << s unless past_keynotes.select { |x| x["name"] == s["name"] }.count > 0
    puts "Past Keynote: #{s['name']}"
  end
  File.open("_data/past-keynotes.yml", "w") { |f| f.write(past_keynotes.to_yaml) }
end

# remove year-specific data files
["_data/community-support*.yml", "_data/day*.yml", "_data/locations.yml", "_data/schedule.yml",
 "_data/speakers.yml", "_data/sponsors.yml"].each do |pat|
  Dir.glob(pat).each do |f|
    File.delete(f)
    puts "- #{f}"
  end
end

# cleanup _posts
Dir.glob("_posts/*.md").each do |f|
  File.delete(f)
  puts "- #{f}"
end

# cleanup assets
["assets/img/sponsors/*.*", "assets/img/conduct/*.*", "assets/img/speakers/*.*",
 "img/theme-images/*.jpg", "img/theme-images/*.png"].each do |pat|
  Dir.glob(pat).each do |f|
    File.delete(f)
    puts "- #{f}"
  end
end
