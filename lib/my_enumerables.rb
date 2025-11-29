module Enumerable
  def my_each_with_index
    return enum_for(:my_each_with_index) unless block_given?

    index = 0
    self.my_each do |item|
      yield(item, index)
      index += 1
    end
    self
  end

  def my_select
    return enum_for(:my_select) unless block_given?

    result = []
    self.my_each do |item|
      result << item if yield(item)
    end
    result
  end

  def my_all?(*arg)
    if block_given?
      self.my_each { |item| return false unless yield(item) }
    elsif !arg.empty?
      self.my_each { |item| return false unless arg.first === item }
    else
      self.my_each { |item| return false unless item }
    end
    true
  end

  def my_any?(*arg)
    if block_given?
      self.my_each { |item| return true if yield(item) }
    elsif !arg.empty?
      self.my_each { |item| return true if arg.first === item }
    else
      self.my_each { |item| return true if item }
    end
    false
  end

  def my_none?(*arg)
    if block_given?
      self.my_each { |item| return false if yield(item) }
    elsif !arg.empty?
      self.my_each { |item| return false if arg.first === item }
    else
      self.my_each { |item| return false if item }
    end
    true
  end

  def my_count(value = nil)
    count = 0

    if block_given?
      self.my_each { |item| count += 1 if yield(item) }
    elsif !value.nil?
      self.my_each { |item| count += 1 if item == value }
    else
      self.my_each { count += 1 }
    end

    count
  end

  def my_map(proc = nil)
    return enum_for(:my_map) unless block_given? || proc

    result = []
    self.my_each do |item|
      if proc
        result << proc.call(item)
      else
        result << yield(item)
      end
    end
    result
  end

  def my_inject(initial)
  accumulator = initial
  self.my_each do |item|
    accumulator = yield(accumulator, item)
  end
  accumulator
  end
end

class Array
  def my_each
    return enum_for(:my_each) unless block_given?

    for i in 0...self.length
      yield(self[i])
    end
    self
  end
end
