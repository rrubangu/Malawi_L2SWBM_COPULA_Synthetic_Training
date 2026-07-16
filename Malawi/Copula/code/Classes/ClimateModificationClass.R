# Defining a function

componentEnum <- function() {
  list(precip = "precip", evap = "evap", nr = "nr",err = "err")
}

ClimateModification <- function(dates_=c(),component_ = componentEnum()$precip,apply_mod_ = TRUE,affect = function(){})
{
  me <- list(
    dates=dates_,
    component = component_,
    apply_mod = apply_mod_,
    affect = affect
  )
  
  # Set the name for the class
  class(me) <- append(class(me), "ClimateModification")
  return(me)
}

# Reserving the name of the function and 
# by using the command <code>UseMethod</code>
# R will search for the appropriate function.
rumbleMod <- function(e)
{
  UseMethod("rumbleMod", e)
}

rumbleMod.default <- function(e)
{
  print("This objects is unable to be handled.")
  return(e)
}

rumbleMod.ClimateModification <- function(e)
{
  print("Rumble Rumble!")
  return(e)
}


