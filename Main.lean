import Lox

namespace CommandLineArguments

inductive Error where
  | tooManyArguments

def process (arguments : List String) : Except Error ExecutionKind := do
  match arguments with
  | [] => .ok .repl
  | [path] => .ok (.file path)
  | _ => .error .tooManyArguments

end CommandLineArguments

def main (args : List String) : IO UInt32 := do
  match CommandLineArguments.process args with
  | .error .tooManyArguments =>
    IO.println "Usage: lox [script]"
    pure 64
  | .ok (.file path) =>
    interpretFile path
    pure 0
  | .ok .repl =>
    repl
    pure 0
