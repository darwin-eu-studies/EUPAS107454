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

# Manage project dependencies
# the following will prompt you to install the various packages used in the study 
# You must have renv package installed. Otherwise, run: install.packages("renv")
#renv::activate()
#renv::restore() 

# load packages -----
library(RPostgres) 
library(DBI)
library(dplyr)
library(dbplyr)
library(CDMConnector)
library(here)
library(log4r)
library(zip)
library(ggplot2)
library(CodelistGenerator)
library(IncidencePrevalence)
library(testthat)
library(PatientProfiles)
library(TreatmentPatterns)
library(DrugUtilisation)
library(CirceR)

# database metadata and connection details -----
# The name/ acronym for the database
db_name <- "....."

# Database connection details -----
db <- dbConnect(".....")
cdm_schema <- "...."
write_schema <- "...."

# Table prefix -----
# any tables created in the database during the analysis will start with this prefix
# we provide the default here but you can change it
# note, any existing tables in your write schema starting with this prefix may
# be dropped during running this analysis
study_prefix <- "dm_pm_"

# Run the study ------
source(here("RunStudy.R"), local = TRUE)
