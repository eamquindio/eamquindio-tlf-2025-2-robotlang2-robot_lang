# RoboLang - Implementación con ANTLR4

Implementación de un analizador léxico y sintáctico para el lenguaje RoboLang usando ANTLR4.

## Estructura del Proyecto

```
robot-lang/
├── src/
│   ├── main/
│   │   ├── antlr4/
│   │   │   └── edu/eam/fundamentos/
│   │   │       └── RoboLang.g4          # Gramática ANTLR4
│   │   └── java/
│   │       └── edu/eam/fundamentos/
│   │           ├── RoboLangMain.java    # Clase principal
│   │           └── [Archivos generados por ANTLR]
│   └── test/
│       ├── java/
│       │   └── edu/eam/fundamentos/
│       │       └── RoboLangTest.java    # Pruebas JUnit
│       └── resources/
│           ├── programas_validos/        # Programas de prueba válidos
│           └── programas_invalidos/      # Programas de prueba inválidos
├── pom.xml                               # Configuración Maven
├── GRAMATICA_BNF.md                     # Documentación de la gramática
└── README.md                            # Este archivo
```

## Requisitos

- Java 11 o superior
- Maven 3.6 o superior

## Compilación y Ejecución

### Compilar el proyecto
```bash
mvn clean compile
```

### Ejecutar las pruebas
```bash
mvn test
```

### Analizar un archivo .robot
```bash
mvn exec:java -Dexec.mainClass="edu.eam.fundamentos.RoboLangMain" -Dexec.args="archivo.robot"
```

## Características del Lenguaje

RoboLang soporta:
- **Comandos de movimiento**: UP, DOWN, LEFT, RIGHT
- **Control de pluma**: PENUP, PENDOWN
- **Estructuras de control**: REPEAT, IF-ELSE, WHILE
- **Sensores**: DIST, TEMP, LIGHT, BATTERY, OBSTACLE
- **Operadores lógicos**: AND, OR, NOT
- **Operadores de comparación**: =, !=, <, <=, >, >=
- **Comentarios**: /* comentario */

## Ejemplos

### Programa válido simple
```robot
PENDOWN;
UP;
RIGHT;
LEFT;
PENUP;
```

### Programa con estructuras de control
```robot
WHILE (BATTERY > 20) {
    IF (OBSTACLE = true) {
        LEFT;
    } ELSE {
        UP;
    }
}
```

## Tests

El proyecto incluye 10 casos de prueba:
- 5 programas válidos que demuestran las características del lenguaje
- 5 programas inválidos que prueban el manejo de errores

Todos los tests están implementados con JUnit 5 y se ejecutan automáticamente con Maven.

## Documentación

Ver [GRAMATICA_BNF.md](GRAMATICA_BNF.md) para la especificación completa de la gramática en BNF y justificaciones detalladas.