# Defining a function
CopulaStrand <- function(og_strand_ = c(),og_ind_ = -1,og_weight=1)
{
  me <- list(strands = list(og_strand_),indexes = c(og_ind_),weights = c(og_weight),latest_ind = og_ind_,latest_strand = og_strand_)
  
  # Set the name for the class
  class(me) <- append(class(me), "CopulaStrand")
  return(me)
}

# Reserving the name of the function and 
# by using the command <code>UseMethod</code>
# R will search for the appropriate function.
rumbleCopula <- function(e)
{
  UseMethod("rumbleCopula", e)
}

rumbleCopula.default <- function(e)
{
  print("This objects is unable to be handled.")
  return(e)
}

rumbleCopula.CopulaStrand <- function(e)
{
  print("Rumble Rumble!")
  return(e)
}


addStrand <- function(e, newStrand,index, newWeight, newStrandUniformDistribution)
{
  UseMethod("addStrand", e)
}

addStrand.default <- function(e, newStrand, index, newWeight, newStrandUniformDistribution)
{
  print("This objects is unable to be handled.")
  return(e)
}

addStrand.CopulaStrand <- function(e, newStrand,newIndex, newWeight, newStrandUniformDistribution)
{
  e$strands = c(e$strands, list(newStrand))
  e$indexes = c(e$indexes,newIndex)
  e$weights= c(e$weights,newWeight)
  e$latest_ind = newIndex
  e$latest_strand = newStrandUniformDistribution
  return(e)
}

sumWeights <- function(e)
{
  UseMethod("sumWeights", e)
}

sumWeights.default <- function(e)
{
  print("This objects is unable to be handled.")
  return(e)
}

sumWeights.CopulaStrand <- function(e)
{
  return(sum(e$weights))
}

