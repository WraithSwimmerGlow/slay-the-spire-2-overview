# frozen_string_literal: true

module Slay
  BUILD = '7tmk-215358'
  SCORES = { "core" => 5, "utils" => 4, "misc" => 1 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 3 }.keys.sort
  end
end

puts Slay::BUILD if $PROGRAM_NAME == __FILE__
# fm8e-7b1c
