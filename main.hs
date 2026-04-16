import System.IO (readFile)

formatList :: [String] -> [(Char, Int)]
formatList list = [(head x, read (tail x) :: Int) | x <- list]

calcDial :: [(Char, Int)] -> (Int, Int)
calcDial l = foldl (\(pos, zeros) (char, value) ->
    let 
       newPos = if char == 'L' 
        then (pos - value) `mod` 100 
	else if char == 'R' 
	then (pos + value) `mod` 100 
	else pos

       newZero = if newPos == 0 
        then zeros + 1 
        else zeros in (newPos, newZero) 
       ) (50, 0) l

main :: IO ()
main = do
  rotateSequence <- readFile "sequence.txt"
  let vectorSequence = filter (not . null) (lines rotateSequence)
  print (calcDial(formatList vectorSequence))
