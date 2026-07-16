
DiversionScenario <- function(params_ = list(),get_diversions_ = function(){},write_metadata_ = function(){},write_date_graph_reg_ = function(){}
                              , div_scheme_ = list(), glsc_scheme_ = list())
{
  me <- list(
    params = params_,
    get_diversions = get_diversions_,
    write_metadata = write_metadata_,
    write_date_graph_reg = write_date_graph_reg_,
    div_scheme= div_scheme_,
    glsc_scheme = glsc_scheme_
  )
  
  # Set the name for the class
  class(me) <- append(class(me), "DiversionScenario")
  return(me)
}

# Reserving the name of the function and 
# by using the command <code>UseMethod</code>
# R will search for the appropriate function.
rumble <- function(e)
{
  UseMethod("rumble", e)
}

rumble.default <- function(e)
{
  print("This objects is unable to be handled.")
  return(e)
}

rumble.DiversionScenario <- function(e)
{
  print("Rumble Rumble!")
  return(e)
}


