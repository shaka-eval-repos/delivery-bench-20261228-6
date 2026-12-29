# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/receiver'

class ReceiverTest < Minitest::Test
  def test_delivers_complete_records_once_in_order_across_partial_chunks
    delivered = []
    receiver = Receiver.new { |id| delivered << id }

    receiver.receive('')
    receiver.receive(%({"id":"a"}\n{"id":))
    assert_equal %w[a], delivered

    receiver.receive(%("b"}\n{"id":"c"}\n{"id":"d"))
    assert_equal %w[a b c], delivered

    receiver.receive("}\n")
    assert_equal %w[a b c d], delivered
  end
end
