# frozen_string_literal: true

require 'inferno_suite_generator/test_modules/search_test'
require 'inferno_suite_generator/core/group_metadata'
require 'inferno_suite_generator/utils/helpers'

module AUCoreTestKit
  module AUCoreV300_PREVIEW1
    class MedicationDispensePatientStatusIncludeMedicationTest < Inferno::Test
      include InfernoSuiteGenerator::SearchTest
      title 'Server returns Medication resources from MedicationDispense search by patient, status and MedicationDispense:medication'
      description %(
This test will perform a search by patient, status and the _include=MedicationDispense:medication

Test will pass if a Medication resources are found in the response.

      )

      id :au_core_v300_preview1_medication_dispense_patient_status_include_patient_status_search_test
      optional

      input :patient_ids,
            title: 'Patient IDs',
            description: 'Comma separated list of patient IDs that in sum contain all MUST SUPPORT elements',
            default: 'baratz-toni, irvine-ronny-lawrence, italia-sofia, howe-deangelo, hayes-arianne, baby-banks-john, banks-mia-leanne'

      def self.properties
        @properties ||= InfernoSuiteGenerator::SearchTestProperties.new(
          resource_type: 'MedicationDispense',
          search_param_names: %w[patient status],
          includes: [{ 'parameter' => 'MedicationDispense:medication', 'target_resource' => 'Medication', 'paths' => ['medicationReference'] }],
          use_any_data_for_search: true
        )
      end

      def self.metadata
        @metadata ||= InfernoSuiteGenerator::Generator::GroupMetadata.new(YAML.load_file(File.join(__dir__, 'metadata.yml'), aliases: true))
      end

      def scratch_resources
        scratch[:medication_dispense_resources] ||= {}
      end

      run do
        run_include_test
      end
    end
  end
end
