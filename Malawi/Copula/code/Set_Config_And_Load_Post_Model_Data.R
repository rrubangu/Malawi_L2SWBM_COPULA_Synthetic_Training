# this is a wrapper script, We don't need to run or source it
library(lubridate)
library(pals)
library(rjson)
palette(alphabet())


# Arguments
directories = T
copula_data = T
l2s_data = T
malawi_data = T
copula_strand =T
stage_storage_sa = T

if (!exists("trial_name")) {
  stop("Variable \"trial_name\" not found! Pick a trial and fill the variable to proceed.")
}
  if (directories) {
    # Set Directories
    print("Set Directories")
    main.dir <- getwd() # current script (Retrieves correct path if script opened directly <i.e. not through RStudio>)
    data.dir <- file.path(main.dir,"data")   # collected data
    output.dir <- file.path(main.dir, "output")     # output from script
    # Create trial directory if not already created, and write trial description to file ##
    if (!file.exists(file.path(output.dir,trial_name))){
      print("Creating New Trial Directory, Must run copula from scratch.")
      dir.create(file.path(output.dir, trial_name)) # Create Trial Folder
      dir.create(file.path(output.dir, trial_name, "plots")) # Create Trial Plots Folder
      dir.create(file.path(output.dir, trial_name, "rds_objects")) # Create Trial Plots Folder
      run_from_scratch = T
      
    }
    params <- fromJSON(file = file.path("params",paste0(trial_name,".json")))
  }
  
  if (copula_data) {
    # Load Copula Data
    print("Load Copula Data")
    copulaPrediction <- readRDS(file.path(params$rds_objects.dir,params$psamp_name))
    copulaPredictionTByGen <- readRDS(file.path(params$rds_objects.dir,"copulaPredictionTByGen.rds"))
    copulaPredictionT = readRDS(file.path(params$rds_objects.dir,params$samp_name))
    PERErryear = readRDS(file.path(params$rds_objects.dir,"PERErryear.rds"))
    CDFs = readRDS(file.path(params$rds_objects.dir,"CDFs.rds"))
  }
  
  if (malawi_data) {
    # Load Malawi Data
    print("Load Malawi Data")
    area.raw <- read.csv(file.path(data.dir,"MalawiArea.csv"))
    SSAS = na.omit(data.frame(read.csv(file.path(data.dir,"Stage-area-volume-salinity.csv"))))
    
    ############################################################################################added march 5 below
    # SSAS has: "Stage..mm." "Area..m2." "Volume..m3." "Salinity..g.l."
    
    SSAS$Stage..m.      <- as.numeric(SSAS$Stage..mm.) / 1000   # mm -> m (ONLY change)
    SSAS$Area..m2.      <- as.numeric(SSAS$Area..m2.)           # keep m2
    SSAS$Volume..ac.ft. <- as.numeric(SSAS$Volume..m3.)         # keep m3 (name kept for compatibility)
    # Salinity already matches name, but keep it explicit:
    SSAS$Salinity..g.l. <- as.numeric(SSAS$Salinity..g.l.)
    
    # quick safety checks
    stopifnot(sum(!is.na(SSAS$Stage..m.)) >= 2)
    stopifnot(sum(!is.na(SSAS$Area..m2.)) >= 2)
    stopifnot(sum(!is.na(SSAS$Volume..ac.ft.)) >= 2)
    ################################################################################################added marcg 5 above
    
    
    malawilakestage = na.omit(data.frame(read.csv(file.path("data","MalawiLakeStaffGauge.csv"))))# this will be Malawi Lake Levels file
    malawilakediversions = na.omit(data.frame(read.csv(file.path("data","MalawiLakeDiversions.csv"))))# this will be Mlawi Outflow file
    # Process Malawi Data
    print("Process Malawi Data")
    area     <- area.raw[which(grepl(as.character(substr(params$l2s_in_st,3,4)),area.raw[,1]))[1]:
                           which(grepl(as.character(substr(params$l2s_in_end,3,4)),area.raw[,1]))[12],]
  
    if (l2s_data) {
      # Load L2S Data
      print("Load L2S Data")
      L2s.med = readRDS(file.path(params$rds_objects.dir,"L2s.med.rds"))
      L2s.med<-L2s.med[1:312,1:4]
      # Process L2S Data
      print("Process L2S Data")

        # Convert Rate-based Components to Rate
      L2s.med.rate <- L2s.med*1000
      L2s.med.rate[,1:2] <- L2s.med.rate[,1:2]/area[,2]
      L2s.med.rate = as.data.frame(L2s.med.rate )
      L2s.med.rate$Date = seq(ymd('1992-01-01'),ymd('2017-12-01'),by='months')

    }
  }

#######################this section was commented out ask Anna why below

  #if (exists("load_jSample") & load_jSample) ###########commented feb 234rd
  if (!exists("load_jSample")) load_jSample <- TRUE
  if (exists("load_jSample") && isTRUE(load_jSample)) {
    

    tryCatch(
      {
        jSample = readRDS(file.path("data","jSample_Joker.rds"))
        
        ###################added below fev 23rd
        print(class(jSample))
        print(dim(jSample))
        print(head(names(jSample), 20))          # if it is a list
        print(head(colnames(jSample), 50))       # if it is a matrix/data.frame
        print(head(rownames(jSample), 50))
        #################added above feb 23rd
        
        
        
        
      },
      error=function(e) {
        message('An Error Occurred Reading jSample - it may not exist because it is large. Go here and download the file into the data folder and try again:
                https://www.dropbox.com/scl/fi/fonrujcf4vbyw3un1fkjv/jSample_Joker.rds?rlkey=nxjndjl03vlwsu2mam7xd0srq&st=cv2gch3y&dl=0 ')
      }
    )
    ############################# I commented bellow feb 23rd
  # #Gather jSample Columns, collect only components
  # 
  #   precip_cols_jSample = which(grepl("MalawiPrecip", colnames(jSample)))
  #   evap_cols_jSample = which(grepl("MalawiEvap", colnames(jSample)))
  #   nr_cols_jSample = which(grepl("MalawiNatRunoff", colnames(jSample)))
  #   err_cols_jSample = which(grepl("MalawiError", colnames(jSample)))
  #   jSample = jSample[,c(precip_cols_jSample,evap_cols_jSample,nr_cols_jSample,err_cols_jSample)] 
  #   
  # 
  #   precip_cols_jSample = which(grepl("MalawiPrecip", colnames(jSample)))
  #   evap_cols_jSample = which(grepl("MalawiEvap", colnames(jSample)))
  #   nr_cols_jSample = which(grepl("MalawiNatRunoff", colnames(jSample)))
  #   err_cols_jSample = which(grepl("MalawiError", colnames(jSample)))
  #   jSample.rate <- t(jSample) * 1000
  #   
  #   jSample.rate[c(precip_cols_jSample,evap_cols_jSample),] <- jSample.rate[c(precip_cols_jSample,evap_cols_jSample),]/area[,2]
  #   jSample.rate = as.data.frame(jSample.rate )
  #   jSample.rate$Date  = seq(ymd('1992-01-01'),ymd('2017-12-01'),by='months')
    
    #######################I added section below feb 23rd
    # ---- Gather only the time-series component columns (not biases/precisions/etc.) ----
    precip_cols_jSample <- grep("^MalawiPrecip\\[", colnames(jSample))
    evap_cols_jSample   <- grep("^MalawiEvap\\[", colnames(jSample))
    nr_cols_jSample     <- grep("^MalawiNatRunoff\\[", colnames(jSample))
    err_cols_jSample    <- grep("^MalawiError\\[", colnames(jSample))
    
    cols_keep <- c(precip_cols_jSample, evap_cols_jSample, nr_cols_jSample, err_cols_jSample)
    if (length(cols_keep) == 0) stop("No Malawi component columns found in jSample.")
    jSample <- jSample[, cols_keep, drop = FALSE]
    
    # ---- Re-find indices AFTER subsetting (so they match jSample col positions) ----
    precip_cols_jSample <- grep("^MalawiPrecip\\[", colnames(jSample))
    evap_cols_jSample   <- grep("^MalawiEvap\\[", colnames(jSample))
    nr_cols_jSample     <- grep("^MalawiNatRunoff\\[", colnames(jSample))
    err_cols_jSample    <- grep("^MalawiError\\[", colnames(jSample))
    
    # ---- Build monthly matrices (months x samples) using YOUR SAME variable name jSample.rate ----
    P  <- t(jSample[, precip_cols_jSample, drop = FALSE]) * 1000
    E  <- t(jSample[, evap_cols_jSample,   drop = FALSE]) * 1000
    NR <- t(jSample[, nr_cols_jSample,     drop = FALSE]) * 1000
    ER <- t(jSample[, err_cols_jSample,    drop = FALSE]) * 1000
    
    # convert P and E from volume to depth using area
    n_months <- nrow(P)
    P <- P / area[1:n_months, 2]
    E <- E / area[1:n_months, 2]
    
    # stack into one object (months x (4*samples)) like your later code expects
    jSample.rate <- as.data.frame(cbind(P, E, NR, ER))
    
    # add correct-length Date
    jSample.rate$Date <- seq(ymd("1992-01-01"), by = "months", length.out = n_months)
    
    
    
    
    cat("dim(jSample) =", paste(dim(jSample), collapse=" x "), "\n")
    cat("dim(jSample.rate) =", paste(dim(jSample.rate), collapse=" x "), "\n")
    cat("Date length =", length(jSample.rate$Date), "\n")
    
  }
#######################I added section above feb 23rd

#######################this section was commented out ask Anna why above

  
  if (l2s_data & !malawi_data) {
    # Load L2S Data
    print("Load L2S Data")
    L2s.med = readRDS(file.path(params$rds_objects.dir,"L2S.med.rds"))
    jSample = readRDS(file.path("data","jSample_Joker.rds"))
  }

  
  if (copula_strand) {
    # Load General Code + Functions
    print("Load Generic Code + Functions")
    source(file.path("code","Classes","CopulaStrandClass.R"))
  }
  
  if (stage_storage_sa) {
    
    ## Units must be in [ft, ac-ft, ac, g/L]
    stage2stor <- function(x, SSAS){
      #return(approx(SSAS$Stage..m.,SSAS$Volume..ac.ft.,xout=x)$y)
      
      # x is stage in meters -> return volume in m^3
      return(approx(SSAS$Stage..m., SSAS$Volume..ac.ft., xout = x, rule = 2)$y)
      
    }
    
    stage2area <- function(x, SSAS){
      #return(approx(SSAS$Stage..m.,SSAS$Area..m2.,xout=x)$y)
      
      # x is stage in meters -> return area in m^2
      return( approx(SSAS$Stage..m., SSAS$Area..m2., xout = x, rule = 2)$y)
    }
    
    stage2sal <- function(x, SSAS){
      #return(approx(SSAS$Stage..m.,SSAS$Salinity..g.l.,xout=x)$y)
      
      # x is stage in meters -> return salinity in g/L
      return( approx(SSAS$Stage..m., SSAS$Salinity..g.l., xout = x, rule = 2)$y)
      

    }
    
    stor2stage <- function(x, SSAS){
      #return(approx(SSAS$Volume..ac.ft.,SSAS$Stage..m.,xout=x)$y)
      
      # x is volume in m^3 -> return stage in meters
      return(approx(SSAS$Volume..ac.ft., SSAS$Stage..m., xout = x, rule = 2)$y)
    }
    
    
  }
  






