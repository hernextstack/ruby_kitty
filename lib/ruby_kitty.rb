# frozen_string_literal: true

require_relative 'ruby_kitty/version'

module RubyKitty
  ROOT = File.expand_path('..', __dir__)
  ARTWORK = File.join(ROOT, 'purrtraits', 'default.md')
  HEARTS_ARTWORK = File.join(ROOT, 'purrtraits', 'hearts.md')

  RED = "\e[38;2;224;17;45m" # Ruby red (#E0112D)
  RESET = "\e[0m"

  QUOTES = [
    'You are purrfect just the way you are.',
    'Every bug is just a feature waiting to be understood.',
    'Small commits, big dreams.',
    'You have the purr-sistence to ship this.',
    'Today is meow or never.',
    'Ruby by day, kitty by night — you do it all.',
    'Great code, like a cat, lands on its feet.',
    'Keep calm and paw on.',
    'You are one in a meowllion.',
    'Chase your bugs the way a cat chases a laser — relentlessly.'
  ].freeze

  def self.render(io: $stdout, color: io.tty?)
    artwork = File.read(ARTWORK, encoding: 'UTF-8')
    artwork = artwork.gsub('♦', "#{RED}♦#{RESET}") if color
    io.puts artwork
  end

  def self.render_hearts(io: $stdout, color: io.tty?)
    artwork = File.read(HEARTS_ARTWORK, encoding: 'UTF-8')
    artwork = artwork.gsub('♡', "#{RED}♡#{RESET}") if color
    io.puts artwork
  end

  def self.random_quote
    QUOTES.sample
  end
end

require 'ruby_kitty/railtie' if defined?(Rails::Railtie)