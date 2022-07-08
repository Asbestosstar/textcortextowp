require 'net/http'
require 'uri'
require 'json'


#gAAAAABix2ldi_3rUuA_3wrPmaFghU6E_VFAZH830SpEzkH38w47aYxL9eST4gmF3ALZI8t7oz2EP0ExFALUcDxeW_s9S2fHb0YL-Sdm0iY8XsYk9n-iBJyVIzalVEg9zpoIxry3pyVc

cortex_keys = IO.readlines('cortex_keys.txt')
keywords = IO.readlines('keywords.txt')


puts 'How many Treads'
threads = gets.chomp.strip


#keywords = ["test0", "test1", "test2", "test3"]
keyword_arrays = keywords.to_a.each_slice( (keywords.size/threads.to_i).round ).to_a
#keyword_arrays = keywords.to_a.each_slice(2).to_a
  #http://heyrod.com/snippets/split-ruby-array-equally.html
#puts keyword_arrays.each_slice( (keyword_arrays.size/threads.to_f).round ).to_a # => [[1, 2], [3, 4], [5]]


threads.to_i.times do |num|
puts keyword_arrays[num].to_a.to_s
puts 'test print' + num.to_s
Process.fork  do
#puts arr.to_a
keyword_arrays[num].to_a.each do |keyword|
#puts keyword

raw_data = '{"prompt":' + keyword.strip + ',"parameters":"","character_count":500,"source_language":"en","category":"Blog Body","temperature":0.7,"n_gen":1,"api_key":' + cortex_keys.sample + '}'

uri = URI.parse("https://api.textcortex.com/hemingwai/generate_text")

#header = "{'Content-Type': 'text/json'}"

# Create the HTTP objects
http = Net::HTTP.new(uri.host, uri.port)
#request = Net::HTTP::Post.new(uri.request_uri, header)
request = Net::HTTP::Post.new(uri.request_uri)
request.body = raw_data.to_json

# Send the request
response = http.request(request)

#puts response

end

end

  Process.waitall

end
