import Lox.Lexer

def hello := "world"

inductive ExecutionKind where
  | file (path : System.FilePath)
  | repl

partial def printTokens (source : String) (output : IO.FS.Stream) : IO Unit := do
  -- for possibleToken in Lexer.new do
  --   match possibleToken with
  --   | _ => sorry
  output.putStrLn source
  output.flush

def interpretFile (path : System.FilePath) : IO Unit := do
  let file ← IO.FS.readFile path
  let stdout ← IO.getStdout
  printTokens file stdout

def IO.getInput (prompt : String) (input : IO.FS.Stream) (output : IO.FS.Stream) : IO String := do
  output.putStr prompt
  output.flush

  let line ← input.getLine
  let line := line.trimAscii.toString
  pure line

partial def repl : IO Unit := do
    let stdout ← IO.getStdout
    let stdin ← IO.getStdin
    let getReplInput := IO.getInput ">" stdin stdout
    let rec loop : IO Unit := do
      let source ← getReplInput
      printTokens source stdout
      if source.toLower != "exit" then loop
    loop
