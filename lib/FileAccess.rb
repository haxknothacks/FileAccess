# frozen_string_literal: true

class Program
  attr_accessor :filename, :file
  def initialize(filename)
    @filename = filename #filename
  end

  def grep(phrase)
    @file = File.open(@filename, 'r')
    if @file
      @file.each_line do |line|
        puts "Line #{@file.lineno}: #{line}" if line =~ /#{phrase}/
      end
    else
      puts "Unable to open file"
    end
  end
end

my_file = Program.new('testfile.txt')
my_file.grep "Kenobi"
