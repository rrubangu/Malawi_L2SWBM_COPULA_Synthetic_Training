model {

  # =========================
  # MAIN MONTHLY LOOP
  # =========================
  # Loop through each month in the posterior estimation period
  for (j in PosteriorStartMonth:PosteriorEndMonth){
    #Priors
    MalawiPrecip[j]~dgamma(PrecipShape[m[j]],PrecipRate[m[j]])                 # Gamma distribution for precipitation
    MalawiEvap[j]~dnorm(EvapMean[m[j]],EvapPrecision[m[j]])                    # Normal distribution for Evaporation
    MalawiNatRunoff[j] <- exp(MalawiLogNatRunoff[j])                           # Calculate natural runoff from its log value 
    MalawiLogNatRunoff[j]~dnorm(NatLogRunoffMean[m[j]],NatLogRunoffPrecision[m[j]]) #Normal distribution for Log Natural Runoff
    #MalawiOutflow[j]~dnorm(OutMean[m[j]],OutPrecision[m[j]]) # added from ari       #Normal distribution for Outflow
    #MalawiLogOutflow[j]~dnorm(LogOutflowMean[m[j]],LogOutflowPrecision[m[j]]) 
    MalawiOutflow[j]=exp(MalawiLogOutflow[j])                                  #Normal distribution for Outflow
    MalawiLogOutflow[j]~dnorm(OutMean[m[j]],OutPrecision[m[j]]) 
    
    
    
    # -------------------------
    # LIKELIHOOD
    # -------------------------
   
    # Likelihood for precipitation
    #yMalawiPrecip1[j]~dnorm(yPrecip1Mean[j],yPrecip1Precision)
    #yMalawiPrecip2[j]~dnorm(yPrecip2Mean[j],yPrecip2Precision)
    yMalawiPrecip3[j]~dnorm(yPrecip3Mean[j],yPrecip3Precision)
    #yMalawiPrecip4[j]~dnorm(yPrecip4Mean[j],yPrecip4Precision)
    yMalawiPrecip5[j]~dnorm(yPrecip5Mean[j],yPrecip5Precision)
    yMalawiPrecip6[j]~dnorm(yPrecip6Mean[j],yPrecip6Precision)
    yMalawiPrecip7[j]~dnorm(yPrecip7Mean[j],yPrecip7Precision)
    yMalawiPrecip8[j]~dnorm(yPrecip8Mean[j],yPrecip8Precision)
    #yMalawiPrecip9[j]~dnorm(yPrecip9Mean[j],yPrecip9Precision)
    #yMalawiPrecip10[j]~dnorm(yPrecip10Mean[j],yPrecip10Precision)
    #yMalawiPrecip11[j]~dnorm(yPrecip11Mean[j],yPrecip11Precision)
    yMalawiPrecip12[j]~dnorm(yPrecip12Mean[j],yPrecip12Precision)
    yMalawiPrecip13[j]~dnorm(yPrecip13Mean[j],yPrecip13Precision)
    
    # Likelihood for evaporation
    # yMalawiEvap1[j]~dnorm(yEvap1Mean[j],yEvap1Precision)
    # yMalawiEvap2[j]~dnorm(yEvap2Mean[j],yEvap2Precision)
    yMalawiEvap3[j]~dnorm(yEvap3Mean[j],yEvap3Precision)
    yMalawiEvap4[j]~dnorm(yEvap4Mean[j],yEvap4Precision)
    yMalawiEvap5[j]~dnorm(yEvap5Mean[j],yEvap5Precision)
    yMalawiEvap6[j]~dnorm(yEvap6Mean[j],yEvap6Precision)
    # yMalawiEvap7[j]~dnorm(yEvap7Mean[j],yEvap7Precision)
    # yMalawiEvap8[j]~dnorm(yEvap8Mean[j],yEvap8Precision)
    # yMalawiEvap9[j]~dnorm(yEvap9Mean[j],yEvap9Precision)
    
    # Likelihood for Natural runoff 
    yMalawiNatRunoff1[j]~dnorm(yNatRunoff1Mean[j],yNatRunoff1Precision)
    #yMalawiNatRunoff2[j]~dnorm(yNatRunoff2Mean[j],yNatRunoff2Precision)
    yMalawiNatRunoff3[j]~dnorm(yNatRunoff3Mean[j],yNatRunoff3Precision)
    yMalawiNatRunoff4[j]~dnorm(yNatRunoff4Mean[j],yNatRunoff4Precision)
    
    # Likelihood for outflow
    #yMalawiOutflow1[j]~dnorm(yOutflow1Mean[j],yOutflow1Precision)#     ?????Play by multiplpy by 0.5   Anna
    yMalawiOutflow2[j]~dnorm(yOutflow2Mean[j],yOutflow2Precision)# mex1
    yMalawiOutflow3[j]~dnorm(yOutflow3Mean[j],yOutflow3Precision)#mex2
    #yMalawiOutflow4[j]~dnorm(yOutflow4Mean[j],yOutflow4Precision)
    #yMalawiOutflow5[j]~dnorm(yOutflow5Mean[j],yOutflow5Precision)
    #yMalawiOutflow6[j]~dnorm(yOutflow6Mean[j],yOutflow6Precision)
    yMalawiOutflow7[j]~dnorm(yOutflow7Mean[j],yOutflow7Precision)
    #yMalawiOutflow8[j]~dnorm(yOutflow8Mean[j],yOutflow8Precision)
    #yMalawiOutflow9[j]~dnorm(yOutflow9Mean[j],yOutflow9Precision)
    
    
    
    # -------------------------
    # MEAN STRUCTURE (BIAS CORRECTION)
    # -------------------------
    #Mean of likelihood function = true mean + bias for each observation
    
    # Mean precipitation with bias
    #yPrecip1Mean[j]=MalawiPrecip[j]+yPrecip1Bias[m[j]]
    #yPrecip2Mean[j]=MalawiPrecip[j]+yPrecip2Bias[m[j]]
    yPrecip3Mean[j]=MalawiPrecip[j]+yPrecip3Bias[m[j]]
    #yPrecip4Mean[j]=MalawiPrecip[j]+yPrecip4Bias[m[j]]
    yPrecip5Mean[j]=MalawiPrecip[j]+yPrecip5Bias[m[j]]
    yPrecip6Mean[j]=MalawiPrecip[j]+yPrecip6Bias[m[j]]
    yPrecip7Mean[j]=MalawiPrecip[j]+yPrecip7Bias[m[j]]
    yPrecip8Mean[j]=MalawiPrecip[j]+yPrecip8Bias[m[j]]
    #yPrecip9Mean[j]=MalawiPrecip[j]+yPrecip9Bias[m[j]]
    #yPrecip10Mean[j]=MalawiPrecip[j]+yPrecip10Bias[m[j]]
    #yPrecip11Mean[j]=MalawiPrecip[j]+yPrecip11Bias[m[j]]
    yPrecip12Mean[j]=MalawiPrecip[j]+yPrecip12Bias[m[j]]
    yPrecip13Mean[j]=MalawiPrecip[j]+yPrecip13Bias[m[j]]
    
    
    
    # Mean evaporation with bias
    # yEvap1Mean[j]=MalawiEvap[j]+yEvap1Bias[m[j]]
    # yEvap2Mean[j]=MalawiEvap[j]+yEvap2Bias[m[j]]
    yEvap3Mean[j]=MalawiEvap[j]+yEvap3Bias[m[j]]
    yEvap4Mean[j]=MalawiEvap[j]+yEvap4Bias[m[j]]
    yEvap5Mean[j]=MalawiEvap[j]+yEvap5Bias[m[j]]
    yEvap6Mean[j]=MalawiEvap[j]+yEvap6Bias[m[j]]
    # yEvap7Mean[j]=MalawiEvap[j]+yEvap7Bias[m[j]]
    # yEvap8Mean[j]=MalawiEvap[j]+yEvap8Bias[m[j]]
    # yEvap9Mean[j]=MalawiEvap[j]+yEvap9Bias[m[j]]
    
    # Mean runoff with bias
    yNatRunoff1Mean[j]=MalawiNatRunoff[j]+yNatRunoff1Bias[m[j]]
    #yNatRunoff2Mean[j]=MalawiNatRunoff[j]+yNatRunoff2Bias[m[j]]
    yNatRunoff3Mean[j]=MalawiNatRunoff[j]+yNatRunoff3Bias[m[j]]
    yNatRunoff4Mean[j]=MalawiNatRunoff[j]+yNatRunoff4Bias[m[j]]
    
    # Mean outflow with bias
    #yOutflow1Mean[j]=MalawiOutflow[j]+yOutflow1Bias[m[j]]
    yOutflow2Mean[j]=MalawiOutflow[j]+yOutflow2Bias[m[j]]
    yOutflow3Mean[j]=MalawiOutflow[j]+yOutflow3Bias[m[j]]
    # yOutflow4Mean[j]=MalawiOutflow[j]+yOutflow4Bias[m[j]]
    # yOutflow5Mean[j]=MalawiOutflow[j]+yOutflow5Bias[m[j]]
    # yOutflow6Mean[j]=MalawiOutflow[j]+yOutflow6Bias[m[j]]
    yOutflow7Mean[j]=MalawiOutflow[j]+yOutflow7Bias[m[j]]
    # yOutflow8Mean[j]=MalawiOutflow[j]+yOutflow8Bias[m[j]]
    #yOutflow9Mean[j]=MalawiOutflow[j]+yOutflow9Bias[m[j]]
    
    
    # Small model error term (helps absorb unexplained variation)
    # yGW1Mean[j]=MonoGW[j]+yGW1Bias[m[j]]
     MalawiError[j]~dnorm(0,0.000001)
    
  }
  
  
  # =========================
  # WATER BALANCE (ROLLING WINDOW)
  # =========================
  # Computes storage change over rolling time period

  #DWR WATER LEVEL
  #For rolling window and Water balance Equation
  for (k in RollPeriod:PosteriorEndMonth){
    yMalawiRStore5[k]~dnorm(MalawiRStore5[k],yMalawiRStore5Precision)

    # Calculate the water balance for each month using the rolling sums
    MalawiRStore5[k]= sum(MalawiPrecip[(k-RollPeriod+1):k])  # Total precipitation over the rolling period
    -sum(MalawiEvap[(k-RollPeriod+1):k])                    # Total evaporation over the rolling period
    +sum(MalawiNatRunoff[(k-RollPeriod+1):k])               # Total runoff over the rolling period
    -sum(MalawiOutflow[(k-RollPeriod+1):k])                  # Total outflow over the rolling period
    +sum(MalawiError[(k-RollPeriod+1):k])                   # Model error adjustment
  }
 
  
  
  # =========================
  # BIAS PARAMETERS (MONTHLY)
  # =========================
  # Bias estimation for different variables
  for (jp in 1:12){
    
    # Bias for precipitation
    #yPrecip1Bias[jp]~dnorm(0,0.01)
    #yPrecip2Bias[jp]~dnorm(0,0.01)
    yPrecip3Bias[jp]~dnorm(0,0.01)
    #yPrecip4Bias[jp]~dnorm(0,0.01)
    yPrecip5Bias[jp]~dnorm(0,0.01)
    yPrecip6Bias[jp]~dnorm(0,0.01)
    yPrecip7Bias[jp]~dnorm(0,0.01)
    yPrecip8Bias[jp]~dnorm(0,0.01)
    #yPrecip9Bias[jp]~dnorm(0,0.01)
    #yPrecip10Bias[jp]~dnorm(0,0.01)
    #yPrecip11Bias[jp]~dnorm(0,0.01)
    yPrecip12Bias[jp]~dnorm(0,0.01)
    yPrecip13Bias[jp]~dnorm(0,0.01)
    
    #Bias for Evaporation
    # yEvap1Bias[jp]~dnorm(0,0.01)
    # yEvap2Bias[jp]~dnorm(0,0.01)
    yEvap3Bias[jp]~dnorm(0,0.01)
    yEvap4Bias[jp]~dnorm(0,0.01)
    yEvap5Bias[jp]~dnorm(-10,0.01)
    yEvap6Bias[jp]~dnorm(10,0.01)
    # yEvap7Bias[jp]~dnorm(-10,0.01)
    # yEvap8Bias[jp]~dnorm(0,0.01)
    # yEvap9Bias[jp]~dnorm(0,0.01)
    
    #Bias for Natural Runoff
    yNatRunoff1Bias[jp]~dnorm(0,0.01)
    #yNatRunoff2Bias[jp]~dnorm(0,0.01)
    yNatRunoff3Bias[jp]~dnorm(0,0.01)
    yNatRunoff4Bias[jp]~dnorm(0,0.01)
    yNatRunoff5Bias[jp]~dnorm(0,0.01)
    yNatRunoff6Bias[jp]~dnorm(0,0.01)
    
    #Bias for Water Outflow
    #yOutflow1Bias[jp]~dnorm(0,0.01)
    yOutflow2Bias[jp]~dnorm(0,0.01)
    yOutflow3Bias[jp]~dnorm(0,0.01)
    # yOutflow4Bias[jp]~dnorm(0,0.01)
    # yOutflow5Bias[jp]~dnorm(0,0.01)
    # yOutflow6Bias[jp]~dnorm(0,0.01)
    yOutflow7Bias[jp]~dnorm(0,0.01)
    # yOutflow8Bias[jp]~dnorm(0,0.01)
   #yOutflow9Bias[jp]~dnorm(0,0.01)
    
   # MalawiError[jp]~dnorm(0,0.000001)		# changed to allow for more model error
    
  }
  
  
  
  # =========================
  # PRECISION PARAMETERS
  # =========================
  # Precision for water storage observations
  yMalawiRStorePrecision~dlnorm(-log(100),1) #dgamma(0.1,0.1)
  yMalawiRStore1Precision~dlnorm(-log(100),1) #dgamma(0.1,0.1)
  yMalawiRStore2Precision~dlnorm(-log(100),1) #dgamma(0.1,0.1)
  yMalawiRStore3Precision~dlnorm(-log(100),1) #dgamma(0.1,0.1)
  yMalawiRStore4Precision~dlnorm(-log(100),1) #dgamma(0.1,0.1)
  yMalawiRStore5Precision~dlnorm(-log(100),1) #dgamma(0.1,0.1)
  yMalawiRStore6Precision~dlnorm(-log(100),1) #dgamma(0.1,0.1)
  
  
  
  
  
  # Precision for precipitation observations
  #yPrecip1Precision~dlnorm(-log(100),1)    #equivalent to mean precision of 0.01 (sd=10)
  #yPrecip2Precision~dlnorm(-log(100),1)
  yPrecip3Precision~dlnorm(-log(100),1)
  #yPrecip4Precision~dgamma(0.1,0.1)
  #yPrecip4Precision~dlnorm(-log(100),1)
  yPrecip5Precision~dlnorm(-log(100),1)
  yPrecip6Precision~dlnorm(-log(100),1)
  yPrecip7Precision~dlnorm(-log(100),1)
  yPrecip8Precision~dlnorm(-log(100),1)
  # yPrecip9Precision~dlnorm(-log(100),1)
  # yPrecip10Precision~dlnorm(-log(100),1)
  # yPrecip11Precision~dlnorm(-log(100),1)
  yPrecip12Precision~dlnorm(-log(100),1)
  yPrecip13Precision~dlnorm(-log(100),1)
  
  # Precision for Evaporation observations
  # yEvap1Precision~dlnorm(-log(100),1)
  # yEvap2Precision~dlnorm(-log(100),1)
  yEvap3Precision~dlnorm(-log(100),1)
  yEvap4Precision~dlnorm(-log(100),1)
  yEvap5Precision~dlnorm(-log(100),1)
  yEvap6Precision~dlnorm(-log(100),1)
  # yEvap7Precision~dlnorm(-log(100),1)
  # yEvap8Precision~dlnorm(-log(100),1)
  # yEvap9Precision~dlnorm(-log(100),1)
  
  # Precision for Natural Runoff observations
  yNatRunoff1Precision~dlnorm(-log(100),1)
  #yNatRunoff2Precision~dlnorm(-log(100),1)
  yNatRunoff3Precision~dlnorm(-log(100),1)
  yNatRunoff4Precision~dlnorm(-log(100),1)
  
  #Precipitation for Water Outflow
  #yOutflowPrecision~dgamma(0.1,0.1)  
  #yOutflowPrecision~dgamma(0.1,0.1) 
  #yOutflowPrecision~dgamma(0.1,0.1) 
  
  # Precision for Water Outflow observations
  #yOutflow1Precision~dlnorm(-log(100),1)
  yOutflow2Precision~dlnorm(-log(100),1)
  yOutflow3Precision~dlnorm(-log(100),1)
  # yOutflow4Precision~dlnorm(-log(100),1)
  # yOutflow5Precision~dlnorm(-log(100),1)
  # yOutflow6Precision~dlnorm(-log(100),1)
  yOutflow7Precision~dlnorm(-log(100),1)
  # yOutflow8Precision~dlnorm(-log(100),1)
  #yOutflow9Precision~dlnorm(-log(100),1)
   
  
  
  # =========================
  # POSTERIOR PREDICTIVE CHECKS
  # =========================
  #Posterior Predictive (PP) Distribution
  for (jp in PosteriorStartMonth:PosteriorEndMonth){
    # Predictive distribution for precipitation
    # yMalawiPrecip1PP[jp]~dnorm(yPrecip1Mean[jp],yPrecip1Precision)
    # yMalawiPrecip2PP[jp]~dnorm(yPrecip2Mean[jp],yPrecip2Precision)
    yMalawiPrecip3PP[jp]~dnorm(yPrecip3Mean[jp],yPrecip3Precision)
    #yMalawiPrecip4PP[jp]~dnorm(yPrecip4Mean[jp],yPrecip4Precision)
    yMalawiPrecip5PP[jp]~dnorm(yPrecip5Mean[jp],yPrecip5Precision)
    yMalawiPrecip6PP[jp]~dnorm(yPrecip6Mean[jp],yPrecip6Precision)
    yMalawiPrecip7PP[jp]~dnorm(yPrecip7Mean[jp],yPrecip7Precision)
    yMalawiPrecip8PP[jp]~dnorm(yPrecip8Mean[jp],yPrecip8Precision)
    # yMalawiPrecip9PP[jp]~dnorm(yPrecip9Mean[jp],yPrecip9Precision)
    # yMalawiPrecip10PP[jp]~dnorm(yPrecip10Mean[jp],yPrecip10Precision)
    # yMalawiPrecip11PP[jp]~dnorm(yPrecip11Mean[jp],yPrecip11Precision)
    yMalawiPrecip12PP[jp]~dnorm(yPrecip12Mean[jp],yPrecip12Precision)
    yMalawiPrecip13PP[jp]~dnorm(yPrecip13Mean[jp],yPrecip13Precision)
    
    # Predictive distribution for evaporation
    # yMalawiEvap1PP[jp]~dnorm(yEvap1Mean[jp],yEvap1Precision)
    # yMalawiEvap2PP[jp]~dnorm(yEvap2Mean[jp],yEvap2Precision)
    yMalawiEvap3PP[jp]~dnorm(yEvap3Mean[jp],yEvap3Precision)
    yMalawiEvap4PP[jp]~dnorm(yEvap4Mean[jp],yEvap4Precision)
    yMalawiEvap5PP[jp]~dnorm(yEvap5Mean[jp],yEvap5Precision)
    yMalawiEvap6PP[jp]~dnorm(yEvap6Mean[jp],yEvap6Precision)
    # yMalawiEvap7PP[jp]~dnorm(yEvap7Mean[jp],yEvap7Precision)
    # yMalawiEvap8PP[jp]~dnorm(yEvap8Mean[jp],yEvap8Precision)
    # yMalawiEvap9PP[jp]~dnorm(yEvap9Mean[jp],yEvap9Precision)
    
    # Predictive distribution for runoff
    yMalawiNatRunoff1PP[jp]~dnorm(yNatRunoff1Mean[jp],yNatRunoff1Precision)
    #yMalawiNatRunoff2PP[jp]~dnorm(yNatRunoff2Mean[jp],yNatRunoff2Precision)
    yMalawiNatRunoff3PP[jp]~dnorm(yNatRunoff3Mean[jp],yNatRunoff3Precision)
    yMalawiNatRunoff4PP[jp]~dnorm(yNatRunoff4Mean[jp],yNatRunoff4Precision)
    
    
    # Predictive distribution for outflow
    #yMalawiOutflow1PP[jp]~dnorm(yOutflow1Mean[jp],yOutflow1Precision)
    yMalawiOutflow2PP[jp]~dnorm(yOutflow2Mean[jp],yOutflow2Precision)
    yMalawiOutflow3PP[jp]~dnorm(yOutflow3Mean[jp],yOutflow3Precision)
    # yMalawiOutflow4PP[jp]~dnorm(yOutflow4Mean[jp],yOutflow4Precision)
    # yMalawiOutflow5PP[jp]~dnorm(yOutflow5Mean[jp],yOutflow5Precision)
    # yMalawiOutflow6PP[jp]~dnorm(yOutflow6Mean[jp],yOutflow6Precision)
    yMalawiOutflow7PP[jp]~dnorm(yOutflow7Mean[jp],yOutflow7Precision)
    # yMalawiOutflow8PP[jp]~dnorm(yOutflow8Mean[jp],yOutflow8Precision)
    #yMalawiOutflow9PP[jp]~dnorm(yOutflow9Mean[jp],yOutflow9Precision)
    
    
    # Make sure use MalawiDStore only
    #Monthly change in Lake level in each month: Captures increase/decrease in water level.
    # yMalawiDStorePP[jp]~dnorm(MalawiDStore[jp],yMalawiRStorePrecision)
    # yMalawiDStore1PP[jp]~dnorm(MalawiDStore[jp],yMalawiRStore1Precision)
    # yMalawiDStore2PP[jp]~dnorm(MalawiDStore[jp],yMalawiRStore2Precision)
    # yMalawiDStore3PP[jp]~dnorm(MalawiDStore[jp],yMalawiRStore3Precision)
    # yMalawiDStore4PP[jp]~dnorm(MalawiDStore[jp],yMalawiRStore4Precision)
    yMalawiDStore5PP[jp]~dnorm(MalawiDStore5[jp],yMalawiRStore5Precision)
    #yMalawiDStore6PP[jp]~dnorm(MalawiDStore6[jp],yMalawiRStore6Precision)
    
    MalawiDStore5[jp]=sum(MalawiPrecip[jp])
    -sum(MalawiEvap[jp])
    +sum(MalawiNatRunoff[jp])
    -sum(MalawiOutflow[jp])
    +sum(MalawiError[jp])
    
    

    #Raw lake water levels: Represents observed water level in mm.
    # waterStoragePP[jp]~dnorm(XwaterStorage[jp],yMalawiRStorePrecision)
    # waterStorage1PP[jp]~dnorm(XwaterStorage1[jp],yMalawiRStore1Precision)
    # waterStorage2PP[jp]~dnorm(XwaterStorage2[jp],yMalawiRStore2Precision)
    # waterStorage3PP[jp]~dnorm(XwaterStorage3[jp],yMalawiRStore3Precision)
    # waterStorage4PP[jp]~dnorm(XwaterStorage4[jp],yMalawiRStore4Precision)
    waterStorage5PP[jp]~dnorm(XwaterStorage5[jp],yMalawiRStore5Precision)
    #waterStorage6PP[jp]~dnorm(XwaterStorage6[jp],yMalawiRStore6Precision)
    
     
     XwaterStorage5[jp]=sum(MalawiPrecip[jp])
     -sum(MalawiEvap[jp])
     +sum(MalawiNatRunoff[jp])
     -sum(MalawiOutflow[jp])
     +sum(MalawiError[jp])
    
  }

  
  
  
  # =========================
  # 6-MONTH ROLLING STORAGE
  # =========================
  for (k in 6:PosteriorEndMonth){
    # yMalawiR6MStorePP[k]~dnorm(MalawiR6MStore[k],yMalawiRStorePrecision)
    # yMalawiR6MStore1PP[k]~dnorm(MalawiR6MStore1[k],yMalawiRStore1Precision)
    # yMalawiR6MStore2PP[k]~dnorm(MalawiR6MStore2[k],yMalawiRStore2Precision)
    # yMalawiR6MStore3PP[k]~dnorm(MalawiR6MStore3[k],yMalawiRStore3Precision)
    # yMalawiR6MStore4PP[k]~dnorm(MalawiR6MStore4[k],yMalawiRStore4Precision)
    yMalawiR6MStore5PP[k]~dnorm(MalawiR6MStore5[k],yMalawiRStore5Precision)
    #yMalawiR6MStore6PP[k]~dnorm(MalawiR6MStore6[k],yMalawiRStore6Precision)
    
    
    MalawiR6MStore5[k]=(sum(MalawiPrecip[(k-6+1):k])
                        -sum(MalawiEvap[(k-6+1):k])
                        +sum(MalawiNatRunoff[(k-6+1):k])
                        -sum(MalawiOutflow[(k-6+1):k])
                        +sum(MalawiError[(k-6+1):k]))

    
  }
    
  
 
  #1 year
  #for(x in 12:PosteriorEndMonth){
  # yMonoR1YStorePP[x]~dnorm(MonoR1YStore[x],yMonoRStorePreci)

  #    MonoR1YStore[x]=(
  #     sum(MonoPrecip[(x-12+1):x])
  #    -sum(MonoEvap[(x-12+1):x])
  #   +sum(MonoRunoff[(x-12+1):x])
  #  +sum(MonoError[m[(x-12+1):x]])
  # ) 
  # }

  #5 years
  #  for (z in 60:PosteriorEndMonth){
  #   yMonoR5YStorePP[z]~dnorm(MonoR5YStore[z],yMonoRStorePreci)
  #    MonoR5YStore[z]=(
  #     sum(MonoPrecip[(z-60+1):z])
  #    -sum(MonoEvap[(z-60+1):z])
  #   +sum(MonoRunoff[(z-60+1):z])
  #  +sum(MonoError[m[(z-60+1):z]])
  #)
  # }

}

  
  
  
  