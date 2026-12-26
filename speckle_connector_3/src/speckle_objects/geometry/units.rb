# frozen_string_literal: true

module SpeckleConnector3
  module SpeckleObjects
    module Geometry
      module Units
        MILLIMETERS = 'mm'
        CENTIMETERS = 'cm'
        METERS = 'm'
        KILOMETERS = 'km'
        INCHES = 'in'
        FEET = 'ft'
        YARDS = 'yd'
        MILES = 'mi'
        NONE = 'none'

        # USInches = "us_in" the smelliest ones, can add later if people scream "USA #1"
        USFEET = 'us_ft' # it happened, absolutely gross

        SUPPORTED_UNITS = [MILLIMETERS, CENTIMETERS, METERS, KILOMETERS,
                           INCHES, FEET, USFEET, YARDS, MILES, NONE].freeze

        def self.unit_supported?(unit)
          SUPPORTED_UNITS.include?(unit)
        end

        # USYards = "us_yd" the smelliest ones, can add later if people scream "USA #1"
        # USMiles = "us_mi" the smelliest ones, can add later if people scream "USA #1"

        def self.get_units_from_string(unit)
          return nil if unit.nil?

          case unit.downcase
          when 'mm', 'mil', 'millimeter', 'millimeters', 'millimetres'
            MILLIMETERS
          when 'cm', 'centimetre', 'centimeter', 'centimetres', 'centimeters'
            CENTIMETERS
          when 'm', 'meter', 'metre', 'meters', 'metres'
            METERS
          when 'inches', 'inch', 'in'
            INCHES
          when 'feet', 'foot', 'ft'
            FEET
          when 'ussurveyfeet'
            USFEET
          when 'yard', 'yards', 'yd'
            YARDS
          when 'miles', 'mile', 'mi'
            MILES
          when 'kilometers', 'kilometer', 'km'
            KILOMETERS
          when 'none'
            NONE
          else
            raise "Cannot understand what unit #{unit} is."
          end
        end

        def self.get_encoding_from_unit(unit)
          case unit
          when MILLIMETERS
            1
          when CENTIMETERS
            2
          when METERS
            3
          when KILOMETERS
            4
          when INCHES
            5
          when FEET
            6
          when YARDS
            7
          when MILES
            8
          else
            0
          end
        end

        def self.get_unit_from_encoding(unit)
          case unit
          when 1
            MILLIMETERS
          when 2
            CENTIMETERS
          when 3
            METERS
          when 4
            KILOMETERS
          when 5
            INCHES
          when 6
            FEET
          when 7
            YARDS
          when 8
            MILES
          else
            NONE
          end
        end
      end
    end
  end
end
