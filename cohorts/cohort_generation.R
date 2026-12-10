# Copyright 2026 European Medicines Agency
#
# This software is developed by the DARWIN EU Coordination Centre
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#
# This study code contains unmodified open source dependencies.

# Get definitions ------
info(logger, "- getting cohort definitions")
baseCohorts <- CDMConnector::readCohortSet(
    here::here("cohorts","Jsons")) %>%
    dplyr::mutate(cohort_name = substr(cohort_name, 5, nchar(cohort_name)))
biomcompCohorts <- CodelistGenerator::codesFromConceptSet(
  path = here("cohorts","Jsons_biom_comp"),
  cdm = cdm)
treatmentCohorts <- CodelistGenerator::codesFromConceptSet(
  path = here("cohorts","Jsons_treatment"),
  cdm = cdm)
treatmentclassCohorts <- CodelistGenerator::codesFromConceptSet(
  path = here("cohorts","Jsons_treatment_class"),
  cdm = cdm)

# Instantiate all cohorts ------
info(logger, "- instantiating cohorts")
cdm <- CDMConnector::generateCohortSet(cdm, 
                                       baseCohorts,
                                       name = "basecohorts",
                                       overwrite = TRUE)

cdm <- CDMConnector::generateConceptCohortSet(cdm = cdm,
                                              name = "bmcm",
                                              conceptSet = biomcompCohorts,
                                              overwrite = TRUE,
                                              end = 1,
                                              limit = "all")
cdm <- DrugUtilisation::generateDrugUtilisationCohortSet(cdm = cdm,
                                                         name = "treat",
                                                         conceptSetList = treatmentCohorts,
                                                         gapEra = 30)
cdm <- DrugUtilisation::generateDrugUtilisationCohortSet(cdm = cdm,
                                                         name = "trclass",
                                                         conceptSetList = treatmentclassCohorts,
                                                         gapEra = 30)
info(logger, "- got cohorts")
