# Ruby 块和迭代器演示

# each 迭代器
puts "=== each ==="
fruits = ['apple', 'banana', 'cherry']
fruits.each { |fruit| puts fruit }

# each_with_index
puts "\n=== each_with_index ==="
fruits.each_with_index { |fruit, i| puts "#{i}: #{fruit}" }

# map (transform)
puts "\n=== map ==="
numbers = [1, 2, 3, 4, 5]
doubled = numbers.map { |n| n * 2 }
puts "Doubled: #{doubled}"

# select (filter)
puts "\n=== select ==="
evens = numbers.select { |n| n.even? }
puts "Evens: #{evens}"

# reject
puts "\n=== reject ==="
odds = numbers.reject { |n| n.even? }
puts "Odds: #{odds}"

# inject/reduce
puts "\n=== inject ==="
sum = numbers.inject(0) { |acc, n| acc + n }
puts "Sum: #{sum}"

product = numbers.inject(1) { |acc, n| acc * n }
puts "Product: #{product}"

# find/detect
puts "\n=== find ==="
found = numbers.find { |n| n > 3 }
puts "First > 3: #{found}"

# any? and all?
puts "\n=== any? and all? ==="
puts "Any > 10: #{numbers.any? { |n| n > 10 }}"
puts "Any > 3: #{numbers.any? { |n| n > 3 }}"
puts "All > 0: #{numbers.all? { |n| n > 0 }}"

# range iteration
puts "\n=== range ==="
(1..5).each { |i| print "#{i} " }
puts

# times 迭代器
puts "\n=== times ==="
5.times { |i| print "#{i} " }
puts

# upto and downto
puts "\n=== upto ==="
2.upto(5) { |i| print "#{i} " }
puts

# step 迭代器
puts "\n=== step ==="
0.step(10, 2) { |i| print "#{i} " }
puts

# yield 示例
def call_three_times
  yield 1
  yield 2
  yield 3
end

puts "\n=== yield ==="
call_three_times { |i| puts "Yield #{i}" }

# block_given?
def maybe_block
  if block_given?
    yield
  else
    puts "No block given"
  end
end

puts "\n=== block_given? ==="
maybe_block
maybe_block { puts "Block executed" }

# 块转换为 proc
puts "\n=== Proc ==="
my_proc = Proc.new { |x| x * 2 }
puts my_proc.call(5)

# lambda
my_lambda = ->(x) { x + 10 }
puts my_lambda.call(5)
