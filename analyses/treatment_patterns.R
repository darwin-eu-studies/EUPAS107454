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

# O6: Treatment patterns: class ----
info(logger, '-- Calculating treatment class patterns of selected drugs')

baseCohorts <- cohort_set(cdm[["basecohorts"]])
treatmentClassCohorts <- cohort_set(cdm[["trclass"]])

dummy <- 1
outputname <- c("dm0", "dm1", "dmj0", "dmj1", "pm0", "pm1", "pmj0", "pmj1")

no_empty_ids <- cdm[["basecohorts"]] %>% 
  dplyr::select(cohort_definition_id) %>% 
  dplyr::distinct() %>% 
  dplyr::pull()

cdm[["trclass_tp"]] <- dplyr::union_all(
  cdm[["basecohorts"]],
  (cdm[["trclass"]] %>%
     dplyr::mutate(cohort_definition_id = cohort_definition_id + 8))
) %>%
  computeQuery()

cohorts <- dplyr::union_all(
  baseCohorts,
  treatmentClassCohorts %>%
    dplyr::mutate(cohort_definition_id = cohort_definition_id + 8) %>% 
    select("cohort_definition_id", "cohort_name")
) %>%
  dplyr::mutate(type = dplyr::if_else(
    cohort_definition_id %in% c(1:8),
    "target",
    "event"
  )) %>%
  dplyr::select(
    "cohortName" = "cohort_name",
    "cohortId" = "cohort_definition_id",
    "type"
  )

cohorts <- data.frame(cohorts)

for(base_id in no_empty_ids) {
  info(logger, paste0('--- Calculating treatment class patterns for base ', base_id))
  
  treatmentPathways = NULL
  output_o6_b <- file.path(here("Results", "class"), outputname[base_id])
  if (!file.exists(output_o6_b)){
    dir.create(output_o6_b, recursive = TRUE)}
  
  cohorts_b <- cohorts %>%
    dplyr::filter(cohortId  == base_id | cohortId > 8)
  
  tryCatch( {
    TreatmentPatterns::executeTreatmentPatterns(
      cohorts = cohorts_b,
      cohortTableName = "trclass_tp",
      outputPath = output_o6_b,
      cdm = cdm,
      addNoPaths = TRUE
    )
  },
  error = function(e) {
    message(paste0("There was an error (possibly no treatment pathways) in the 
                   treatment pattern calculation of the base cohort ", outputname[dummy]))
  }
  )
  
  tryCatch( {
    treatmentPathways <- read.csv(here(output_o6_b, "treatmentPathways.csv"))
  },
  error = function(e) {
  }
  )
  
  if(!is.null(treatmentPathways)) {
    treatmentPathways <- read.csv(here(output_o6_b, "treatmentPathways.csv"))
    outputFile <- tempfile(pattern = "mySunburstPlot", tmpdir = output_o6_b, fileext = ".html")
    tryCatch( {
      TreatmentPatterns::createSunburstPlot(
        treatmentPathways %>%
          dplyr::filter(sex == "all", age == "all", indexYear == "all"),
        outputFile
      )    },
      error = function(e) {
        message("Error creating Sunburst Plot")
      }
    )
    
    if(nrow(treatmentPathways) > 1) {
      outputFile <- tempfile(pattern = "mySankeyDiagram", tmpdir = output_o6_b, fileext = ".html")
      tryCatch( {
        TreatmentPatterns::createSankeyDiagram(
          treatmentPathways %>%
            dplyr::filter(sex == "all", age == "all", indexYear == "all"),
          outputFile
        )
      },
      error = function(e) {
        message("Error creating Sankey Plot")
      }
      )
    }
  }
  
  dummy <- dummy + 1
  
}


# O6: Treatment patterns: drug -----
info(logger, '-- Calculating treatment patterns of selected drugs')

baseCohorts <- cohort_set(cdm[["basecohorts"]])
treatmentCohorts <- cohort_set(cdm[["treat"]])

dummy <- 1
outputname <- c("dm0", "dm1", "dmj0", "dmj1", "pm0", "pm1", "pmj0", "pmj1")
no_empty_ids <- cdm[["basecohorts"]] %>% 
  dplyr::select(cohort_definition_id) %>% 
  dplyr::distinct() %>% 
  dplyr::pull()

cdm[["treat_tp"]] <- dplyr::union_all(
  cdm[["basecohorts"]],
  cdm[["treat"]] %>%
    dplyr::mutate(cohort_definition_id = cohort_definition_id + 8)
) %>%
  computeQuery()

cohorts <- dplyr::union_all(
  baseCohorts,
  treatmentCohorts %>%
    dplyr::mutate(cohort_definition_id = cohort_definition_id + 8) %>%
    dplyr::select("cohort_definition_id", "cohort_name")
) %>%
  dplyr::mutate(type = dplyr::if_else(
    cohort_definition_id %in% c(1:8),
    "target",
    "event"
  )) %>%
  dplyr::select(
    "cohortName" = "cohort_name",
    "cohortId" = "cohort_definition_id",
    "type"
  )

cohorts <- data.frame(cohorts)

for(base_id in no_empty_ids) {
  info(logger, paste0('--- Calculating treatment patterns for base ', base_id))
  
  treatmentPathways = NULL
  output_o6_b <- here("Results", "drug", outputname[base_id])
  if (!file.exists(output_o6_b)){
    dir.create(output_o6_b, recursive = TRUE)}
  
  cohorts_b <- cohorts %>%
    dplyr::filter(cohortId  == base_id | cohortId > 8)
  
  tryCatch( {
    TreatmentPatterns::executeTreatmentPatterns(
      cohorts = cohorts_b,
      cohortTableName = "treat_tp",
      outputPath = output_o6_b,
      cdm = cdm,
      addNoPaths = TRUE
    )
  },
  error = function(e) {
    message(paste0("There was an error (possibly no treatment pathways) in the 
                   treatment pattern calculation of the base cohort ", outputname[dummy]))
  }
  )
  
  tryCatch( {
    treatmentPathways <- read.csv(here(output_o6_b, "treatmentPathways.csv"))
  },
  error = function(e) {
  }
  )
  
  if(!is.null(treatmentPathways)) {
    treatmentPathways <- read.csv(here(output_o6_b, "treatmentPathways.csv"))
    outputFile <- tempfile(pattern = "mySunburstPlot", tmpdir = output_o6_b, fileext = ".html")
    tryCatch( {
      TreatmentPatterns::createSunburstPlot(
        treatmentPathways %>%
          dplyr::filter(sex == "all", age == "all", indexYear == "all"),
        outputFile
      )    },
      error = function(e) {
        message("Error creating Sunburst Plot")
      }
    )
    
    if(nrow(treatmentPathways) > 1) {
      outputFile <- tempfile(pattern = "mySankeyDiagram", tmpdir = output_o6_b, fileext = ".html")
      tryCatch( {
        TreatmentPatterns::createSankeyDiagram(
          treatmentPathways %>%
            dplyr::filter(sex == "all", age == "all", indexYear == "all"),
          outputFile
        )
      },
      error = function(e) {
        message("Error creating Sankey Plot")
      }
      )
    }
  }
  
  dummy <- dummy + 1
  
}

