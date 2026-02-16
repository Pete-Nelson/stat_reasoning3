library(dagitty)

mydag <- dagitty("dag {
                 X -> Y
                 X <- U <- A -> C -> Y
                 U -> B <- C
                 U [unobserved]
                 }")

ggdag(mydag)

impliedConditionalIndependencies(mydag)

adjustmentSets(mydag,
               exposure = 'X', # exposure = predictor variable
               outcome = 'Y')  # outcome = response variable

# results: include either 'C' or 'A' in the model