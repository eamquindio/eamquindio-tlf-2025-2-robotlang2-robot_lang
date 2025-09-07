grammar RoboLang;

// Parser Rules

program
    : statement* EOF
    ;

statement
    : simpleCommand
    | repeatBlock
    | ifStatement
    | whileLoop
    ;

simpleCommand
    : movement SEMICOLON
    | penCommand SEMICOLON
    ;

movement
    : UP
    | DOWN
    | LEFT
    | RIGHT
    ;

penCommand
    : PENUP
    | PENDOWN
    ;

repeatBlock
    : REPEAT NUMBER LBRACE statementList RBRACE
    ;

ifStatement
    : IF LPAREN condition RPAREN LBRACE statementList RBRACE elseClause?
    ;

elseClause
    : ELSE LBRACE statementList RBRACE
    ;

whileLoop
    : WHILE LPAREN condition RPAREN LBRACE statementList RBRACE
    ;

statementList
    : statement*
    ;

condition
    : orExpression
    ;

orExpression
    : andExpression (OR andExpression)*
    ;

andExpression
    : notExpression (AND notExpression)*
    ;

notExpression
    : NOT notExpression
    | comparison
    | LPAREN condition RPAREN
    ;

comparison
    : sensor comparisonOperator value
    | booleanSensor EQ booleanValue
    | booleanSensor NEQ booleanValue
    ;

sensor
    : DIST
    | TEMP
    | LIGHT
    | BATTERY
    ;

booleanSensor
    : OBSTACLE
    ;

value
    : NUMBER
    ;

booleanValue
    : TRUE
    | FALSE
    ;

comparisonOperator
    : EQ
    | NEQ
    | LT
    | LTE
    | GT
    | GTE
    ;

// Lexer Rules

// Keywords
UP       : 'UP';
DOWN     : 'DOWN';
LEFT     : 'LEFT';
RIGHT    : 'RIGHT';
PENUP    : 'PENUP';
PENDOWN  : 'PENDOWN';
REPEAT   : 'REPEAT';
IF       : 'IF';
ELSE     : 'ELSE';
WHILE    : 'WHILE';

// Sensors
DIST     : 'DIST';
TEMP     : 'TEMP';
LIGHT    : 'LIGHT';
BATTERY  : 'BATTERY';
OBSTACLE : 'OBSTACLE';

// Boolean values
TRUE     : 'true';
FALSE    : 'false';

// Logical operators
NOT      : 'NOT';
AND      : 'AND';
OR       : 'OR';

// Comparison operators
EQ       : '=';
NEQ      : '!=';
LT       : '<';
LTE      : '<=';
GT       : '>';
GTE      : '>=';

// Delimiters
LPAREN   : '(';
RPAREN   : ')';
LBRACE   : '{';
RBRACE   : '}';
SEMICOLON: ';';

// Numbers
NUMBER   : [0-9]+;

// Comments
COMMENT  : '/*' .*? '*/' -> skip;

// Whitespace
WS       : [ \t\r\n]+ -> skip;