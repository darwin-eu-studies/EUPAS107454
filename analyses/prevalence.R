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

# O1: Point Prevalence (and Period Prevalence, SA)
info(logger, '-- Calculating point and period prevalence for main outcomes')

info(logger, "--- Age & Sex strata")
cdm <- generateDenominatorCohortSet(
  cdm =  cdm, name = "denominator",
  cohortDateRange = c(as.Date("2006-01-01"), NA),
  ageGroup = list(c(0,2),c(3,6),c(7,11),c(13,18),c(19,150),c(0,18)),
  sex = c("Male", "Female", "Both"), 
  overwrite = TRUE
)

info(logger, "---- Point prevalence")
pointprev <- estimatePointPrevalence(
  cdm = cdm, denominatorTable = "denominator", 
  outcomeTable = "basecohorts", 
  minCellCount = 5)
write.csv(pointprev, 
          here("Results",
          paste0("PointPrev_All_", cdmName(cdm), ".csv")))

attr(pointprev, "attrition") <- attr(pointprev, "attrition") %>%
  dplyr::mutate(dplyr::across(dplyr::starts_with("number") | 
                                dplyr::starts_with("excluded"), ~ 
                                dplyr::if_else(.x < 5, NA, .x)))
write.csv(attr(pointprev, "attrition"), 
          here("Results",
               paste0("PointPrev_All_attrition_", cdmName(cdm), ".csv")))

info(logger, "---- Period prevalence")
periodprev <- estimatePeriodPrevalence(
  cdm = cdm, denominatorTable = "denominator",
  outcomeTable = "basecohorts", 
  minCellCount = 5)
write.csv(periodprev, 
          here("Results",
               paste0("PeriodPrev_All_", cdmName(cdm), ".csv")))

attr(periodprev, "attrition") <- attr(periodprev, "attrition") %>%
  dplyr::mutate(dplyr::across(dplyr::starts_with("number") | 
                                dplyr::starts_with("excluded"), ~ 
                                dplyr::if_else(.x < 5, NA, .x)))
write.csv(attr(periodprev, "attrition"), 
          here("Results",
               paste0("PeriodPrev_All_attrition_", cdmName(cdm), ".csv")))
