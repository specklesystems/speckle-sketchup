# frozen_string_literal: true

require_relative '../../../test_helper'
require_relative '../../../../speckle_connector_3/src/speckle_objects/geometry/length'

module SpeckleConnector3
  module SpeckleObjects
    module Geometry
      class LengthTest < Minitest::Test
        NativeLength = Struct.new(:unit) do
          def mile
            :mile
          end

          def km
            :km
          end
        end

        SpeckleLength = Struct.new(:unit) do
          def to_mile
            :to_mile
          end

          def to_km
            :to_km
          end
        end

        def test_length_to_native_miles_calls_sketch_up_mile
          assert_equal(:mile, Geometry.length_to_native(NativeLength.new, 'mi'))
        end

        def test_length_to_native_kilometres_calls_sketch_up_km
          assert_equal(:km, Geometry.length_to_native(NativeLength.new, 'km'))
        end

        def test_length_to_speckle_miles_calls_to_mile
          assert_equal(:to_mile, Geometry.length_to_speckle(SpeckleLength.new, 'mi'))
        end

        def test_length_to_speckle_kilometres_calls_to_km
          assert_equal(:to_km, Geometry.length_to_speckle(SpeckleLength.new, 'km'))
        end
      end
    end
  end
end
