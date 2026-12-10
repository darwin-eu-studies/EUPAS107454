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

# study components -----
run_prevalence <- TRUE
run_characterisation <- TRUE
run_treatment_patterns <- TRUE

# start log ------
log_file <- paste0(here("Results", "log.txt"))
logger <- create.logger()
logfile(logger) <- log_file
level(logger) <- "INFO"
# cdm reference -----
cdm <- cdmFromCon(db, 
                  cdm_schema, 
                  writeSchema = c(schema = write_schema, 
                                  prefix = study_prefix),
                  cdmName = db_name)

# cohort generation ------
info(logger, 'INSTANTIATING COHORTS')
source(here("cohorts", "cohort_generation.R"), local = TRUE)

# cdm snapshot ----
info(logger, 'CDM SNAPSHOT')
write.csv(snapshot(cdm), 
          here("Results", paste0("cdm_snapshot_", cdmName(cdm), ".csv")))

# Objective 1: prevalence -----
if(run_prevalence) {
  info(logger, 'PREVALENCE')
  tryCatch({
    source(here("analyses","prevalence.R"), local = TRUE)
  }, error = function(e) {
    writeLines(as.character(e),
               here("Results", "error_prevalence.txt"))
  })
}

cdm[["basecohorts"]] <- cdm[["basecohorts"]] %>% 
  filter(cohort_start_date > as.Date("2006-01-01")) %>%
  record_cohort_attrition("Cohort entry on or after 2006-01-01")
write.csv(cohort_attrition(cdm[["basecohorts"]]) %>% 
            left_join(cohort_set(cdm[["basecohorts"]]),
                      by = "cohort_definition_id"), 
          file = here("Results", 
                      paste0("cohort_attrition_", cdmName(cdm), ".csv")))

# Objective 2 to 5: characterisation -----
if(run_characterisation) {
  info(logger, 'CHARACTERISATION')
  tryCatch({
    source(here("analyses","characterisation.R"), local = TRUE)
  }, error = function(e) {
    writeLines(as.character(e),
               here("Results", "error_characterisation.txt"))
  })
}

# Objective 6: treatment patterns -----
if(run_treatment_patterns) {
  info(logger, 'TREATMENT PATTERNS')
    tryCatch({
    source(here("analyses","treatment_patterns.R"), local = TRUE)
  }, error = function(e) {
    writeLines(as.character(e),
               here("Results", "error_treatment_patterns.txt"))
  })}

# Create zip file -----
info(logger, 'SAVED RESULTS IN THE OUTPUT FOLDER')
zip(zipfile = file.path("Results",paste0("Results_", db_name, ".zip")),
    files = list.files("Results", recursive = TRUE, 
                   full.names = TRUE))

print("Done!")
print("If all has worked, there should now be a zip file with your results
      in the output folder to share")
print("Thank you for running the study!")

