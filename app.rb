# frozen_string_literal: true

module Slay
  BUILD = '7tmk-215358'
  SCORES = { "core" => 2, "utils" => 1, "misc" => 2 }.freeze

  def self.hot
    SCORES.select { |_key, value| value >= 6 }.keys.sort
  end
end

puts Slay::BUILD if $PROGRAM_NAME == __FILE__
# m292-4595
