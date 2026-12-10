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

# O2: Characterisation -----
info(logger, '-- Calculating characterisation of base cohorts')
info(logger, '--- Age and sex at index date')

summ <- PatientProfiles::summariseCharacteristics(
  cdm[["basecohorts"]],
  ageGroup = list("age_group" = list(c(0,2), c(3,6), c(7,12), c(13,18), 
                                     c(19,150))))
write.csv(summ,
          file = here("Results", 
                      paste0("indexdate_characteristics_", cdmName(cdm), ".csv")))

info(logger, '--- Large scale characterisation')
lsc <- PatientProfiles::summariseLargeScaleCharacteristics(
  cdm[["basecohorts"]],
  window = list(c(-Inf, -365), c(-364, -91), c(-90, -31), c(-30, -1),
                c(0, 0), c(1, 90), c(91, 180), c(181, 365), c(366, 1095), 
                c(1096, 1825), c(1826, Inf)),
  eventInWindow = c("condition_occurrence", "drug_exposure", "measurement")
)
write.csv(lsc,
          file = here("Results", 
                      paste0("largescale_characteristics_", cdmName(cdm), ".csv")))

# O3 and O5: Biomarkers,clinical manifestations and disease complications -----
info(logger, '-- Calculating occurence of biomarkers, clinical manifestations and disease complications for PM, DM, JPM, JDM')
suppressMessages(
  summ_dm <- PatientProfiles::summariseCharacteristics(
    cdm[["basecohorts"]],
    cohortIntersect = 
      list(
        "clinicaldm_1" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(-Inf, -365)),
        "clinicaldm_2" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(-364, -91)),
        "clinicaldm_3" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(-90, -31)),
        "clinicaldm_4" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(-30, -1)),
        "clinicaldm_5" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(0, 0)),
        "clinicaldm_6" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(1, 90)),
        "clinicaldm_7" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(91, 180)),
        "clinicaldm_8" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(181, 365)),
        "clinicaldm_9" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(366, 1095)),
        "clinicaldm_10" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(1096, 1825)),
        "clinicaldm_11" = list(
          targetCohortTable = "bmcm", value = "flag", window = c(1826, Inf))
      ))
)
write.csv(summ_dm,
          file = here("Results", 
                      paste0("biomarkers_clinical_manifestations_complications_occurrence_", cdmName(cdm), ".csv")))

# 06: treatments ----- 
info(logger, '-- Calculating occurence of treatments')
suppressMessages(
summ_treat <- PatientProfiles::summariseCharacteristics(
  cdm[["basecohorts"]],
  cohortIntersect = list(
    "treatments_1" = list(targetCohortTable = "treat", value = "flag", 
                        window = list(c(-Inf, -365))),
    "treatments_2" = list(targetCohortTable = "treat", value = "flag", 
                        window = list(c(-364, -91))),
    "treatments_3" = list(targetCohortTable = "treat", value = "flag", 
                                              window = list(c(-90, -31))),
    "treatments_4" = list(targetCohortTable = "treat", value = "flag", 
                                                window = list(c(-30, -1))),
    "treatments_5" = list(targetCohortTable = "treat", value = "flag", 
                                                window = list(c(0, 0))), 
    "treatments_6" = list(targetCohortTable = "treat", value = "flag", 
                                                window = list(c(1, 90))),  
    "treatments_7" = list(targetCohortTable = "treat", value = "flag", 
                          window = list(c(91, 180))),  
    "treatments_8" = list(targetCohortTable = "treat", value = "flag", 
                          window = list(c(181, 365))),  
    "treatments_9" = list(targetCohortTable = "treat", value = "flag", 
                          window = list(c(366, 1095))),  
    "treatments_10" = list(targetCohortTable = "treat", value = "flag", 
                          window = list(c(1096, 1825))),   
    "treatments_11" = list(targetCohortTable = "treat", value = "flag", 
                           window = list(c(1826, Inf)))))
)
write.csv(summ_treat,
          file = here("Results", 
                      paste0("treatments_", cdmName(cdm), ".csv")))


info(logger, '-- Calculating occurence of treatment class')
suppressMessages(
  summ_trclass <- PatientProfiles::summariseCharacteristics(
    cdm[["basecohorts"]],
    cohortIntersect = list(
      "trclass_1" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(-Inf, -365))),
      "trclass_2" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(-364, -91))),
      "trclass_3" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(-90, -31))),
      "trclass_4" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(-30, -1))),
      "trclass_5" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(0, 0))), 
      "trclass_6" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(1, 90))),  
      "trclass_7" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(91, 180))),  
      "trclass_8" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(181, 365))),  
      "trclass_9" = list(targetCohortTable = "trclass", value = "flag", 
                            window = list(c(366, 1095))),  
      "trclass_10" = list(targetCohortTable = "trclass", value = "flag", 
                             window = list(c(1096, 1825))),   
      "trclass_11" = list(targetCohortTable = "trclass", value = "flag", 
                             window = list(c(1826, Inf)))))
)
write.csv(summ_trclass,
          file = here("Results", 
                      paste0("treatment_class_", cdmName(cdm), ".csv")))
