namespace Token

inductive Kind where
  -- Single-character tokens
  | leftParen | rightParen | leftBrace | rightBrace
  | comma | dot | minus | plus | semicolon | slash | star

  -- One or two character tokens
  | bang | bangEqual
  | equal | equalEqual
  | greater | greaterEqual
  | less | lessEqual

  -- Literals
  | identifier | string | number

  -- Keywords
  | and | class | else | false | fun | for | if | nil | or
  | print | return | super | this | true | var | while

  -- End of file
  | eof
  deriving Repr

inductive Literal where
  | identifier (value : String)
  | string (value : String)
  | number (value : Float)
  deriving Repr

end Token

structure Token where
  new ::
  kind : Token.Kind
  lexeme : String
  literal : Option Token.Literal
  line : Nat
  deriving Repr

namespace Token
instance : ToString Token where
  toString t := s!"{repr t}"
end Token
