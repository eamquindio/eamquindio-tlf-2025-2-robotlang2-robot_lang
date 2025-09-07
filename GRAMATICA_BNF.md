# Gramática BNF de RoboLang

## Definición Formal de la Gramática

### Símbolos No Terminales
- `<program>`: Programa completo
- `<statement>`: Declaración individual
- `<simpleCommand>`: Comando simple de movimiento o pluma
- `<movement>`: Comando de movimiento
- `<penCommand>`: Comando de pluma
- `<repeatBlock>`: Bloque de repetición
- `<ifStatement>`: Declaración condicional
- `<elseClause>`: Cláusula else opcional
- `<whileLoop>`: Bucle while
- `<statementList>`: Lista de declaraciones
- `<condition>`: Condición lógica
- `<orExpression>`: Expresión OR
- `<andExpression>`: Expresión AND
- `<notExpression>`: Expresión NOT
- `<comparison>`: Comparación básica
- `<sensor>`: Sensor numérico
- `<booleanSensor>`: Sensor booleano
- `<value>`: Valor numérico
- `<booleanValue>`: Valor booleano
- `<comparisonOperator>`: Operador de comparación

### Símbolos Terminales
- Comandos de movimiento: `UP`, `DOWN`, `LEFT`, `RIGHT`
- Comandos de pluma: `PENUP`, `PENDOWN`
- Palabras clave: `REPEAT`, `IF`, `ELSE`, `WHILE`
- Sensores numéricos: `DIST`, `TEMP`, `LIGHT`, `BATTERY`
- Sensor booleano: `OBSTACLE`
- Valores booleanos: `true`, `false`
- Operadores lógicos: `NOT`, `AND`, `OR`
- Operadores de comparación: `=`, `!=`, `<`, `<=`, `>`, `>=`
- Delimitadores: `(`, `)`, `{`, `}`, `;`
- Números: `[0-9]+`

## Gramática en BNF

```bnf
<program> ::= <statement>* EOF

<statement> ::= <simpleCommand>
              | <repeatBlock>
              | <ifStatement>
              | <whileLoop>

<simpleCommand> ::= <movement> ";"
                  | <penCommand> ";"

<movement> ::= "UP" | "DOWN" | "LEFT" | "RIGHT"

<penCommand> ::= "PENUP" | "PENDOWN"

<repeatBlock> ::= "REPEAT" <NUMBER> "{" <statementList> "}"

<ifStatement> ::= "IF" "(" <condition> ")" "{" <statementList> "}" <elseClause>?

<elseClause> ::= "ELSE" "{" <statementList> "}"

<whileLoop> ::= "WHILE" "(" <condition> ")" "{" <statementList> "}"

<statementList> ::= <statement>*

<condition> ::= <orExpression>

<orExpression> ::= <andExpression> ("OR" <andExpression>)*

<andExpression> ::= <notExpression> ("AND" <notExpression>)*

<notExpression> ::= "NOT" <notExpression>
                  | <comparison>
                  | "(" <condition> ")"

<comparison> ::= <sensor> <comparisonOperator> <value>
               | <booleanSensor> "=" <booleanValue>
               | <booleanSensor> "!=" <booleanValue>

<sensor> ::= "DIST" | "TEMP" | "LIGHT" | "BATTERY"

<booleanSensor> ::= "OBSTACLE"

<value> ::= <NUMBER>

<booleanValue> ::= "true" | "false"

<comparisonOperator> ::= "=" | "!=" | "<" | "<=" | ">" | ">="

<NUMBER> ::= [0-9]+
```

## Precedencia y Asociatividad de Operadores

La gramática implementa la siguiente precedencia de operadores (de mayor a menor):
1. `NOT` - Mayor precedencia
2. `AND` - Precedencia media
3. `OR` - Menor precedencia

La asociatividad es de izquierda a derecha para `AND` y `OR`.

## Características de la Gramática

### No Ambigüedad
La gramática es no ambigua debido a:
- Uso explícito de paréntesis para condiciones
- Llaves obligatorias para bloques de código
- Punto y coma obligatorio para comandos simples
- Precedencia clara de operadores lógicos

### Estructura del Lenguaje
1. **Comandos Simples**: Cada comando debe terminar con `;`
2. **Bloques**: Todos los bloques de código requieren llaves `{}`
3. **Condiciones**: Todas las condiciones requieren paréntesis `()`
4. **Comentarios**: Soporta comentarios multilínea con `/* */`

## Justificación de Programas Válidos

### Programa 1: Movimientos Simples
```
PENDOWN; UP; RIGHT; LEFT; PENUP;
```
**Válido porque**: Cada comando simple termina con punto y coma.

### Programa 2: Repetición
```
REPEAT 3 { UP; RIGHT; }
```
**Válido porque**: Usa la sintaxis correcta de REPEAT con número, llaves y comandos dentro.

### Programa 3: Condicional
```
IF (OBSTACLE = true) { LEFT; } ELSE { UP; }
```
**Válido porque**: Usa paréntesis para la condición, llaves para los bloques y sintaxis ELSE correcta.

### Programa 4: Bucle con Condición Compuesta
```
WHILE (BATTERY > 20 AND NOT (OBSTACLE = true)) { UP; RIGHT; }
```
**Válido porque**: Respeta la precedencia de operadores y usa paréntesis correctamente.

### Programa 5: Laberinto Complejo
```
WHILE (LIGHT < 90) {
  IF (OBSTACLE = false) { RIGHT; }
  ELSE {
    IF (OBSTACLE = false) { DOWN; }
    ELSE {
      IF (OBSTACLE = false) { LEFT; }
      ELSE {
        IF (OBSTACLE = false) { UP; }
        ELSE {
          LEFT; LEFT; UP;
        }
      }
    }
  }
}
```
**Válido porque**: Anida correctamente las estructuras de control con llaves y paréntesis apropiados.

## Justificación de Programas Inválidos

### Programa 1: Falta Punto y Coma
```
UP
```
**Inválido porque**: Los comandos simples requieren punto y coma al final.

### Programa 2: REPEAT Mal Formado
```
REPEAT 5 UP; RIGHT;
```
**Inválido porque**: REPEAT requiere llaves para delimitar el bloque de comandos.

### Programa 3: Paréntesis Incorrectos
```
IF DIST < 5 { UP; }
```
**Inválido porque**: La condición del IF debe estar entre paréntesis.

### Programa 4: Operador Inválido
```
WHILE (BATTERY == 50) { UP; }
```
**Inválido porque**: El operador `==` no existe en el lenguaje, debe usar `=`.

### Programa 5: Comando Inválido
```
JUMP;
```
**Inválido porque**: `JUMP` no es un comando válido en RoboLang.