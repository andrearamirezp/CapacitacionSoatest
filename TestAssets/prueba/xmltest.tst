---
parasoftVersion: 2025.2.0
productVersion: 10.7.3
schemaVersion: 3
suite:
  $type: TestSuite
  name: Test Suite
  hasEnvironmentConfig: true
  lastModifiedBy: arami
  tests:
  - $type: ToolTest
    name: Extension Tool
    testID: 1
    tool:
      $type: MethodTool
      dataSourceNames:
      - pokemon
      iconName: Method
      name: Extension Tool
      method:
        hasCode: true
        code:
          $type: ScriptCode
          input:
            useText: true
            textInput:
              $type: ScriptingTextInput
              text: "import com.parasoft.api.*\r\nimport java.nio.file.Files\r\nimport\
                \ java.nio.file.Paths\r\nimport java.nio.charset.StandardCharsets\r\
                \nimport java.nio.file.StandardOpenOption\r\nimport java.text.SimpleDateFormat\r\
                \n\r\n// ===============================\r\n// FUNCIÓN PRINCIPAL\r\
                \n// ===============================\r\nvoid guardarRespuesta(Object\
                \ input, ScriptingContext context) {\r\n\r\n    try {\r\n        //\
                \ 2️⃣ Fecha actual para archivo diario\r\n        String currentDate\
                \ = new SimpleDateFormat(\"yyyy-MM-dd\").format(new Date())\r\n\r\n\
                \        // 3️⃣ Ruta base para guardar archivos (MODIFICAR)\r\n  \
                \      String folderPath = \"C:/ParasoftResponses\"\r\n\r\n      \
                \  // 4️⃣ Crear carpeta si no existe\r\n        Files.createDirectories(Paths.get(folderPath))\r\
                \n\r\n        // 5️⃣ Nombre del archivo diario\r\n        def nombre\
                \ = context.getValue(\"nombre\")\r\n        String fileName = \"Pokemon\"\
                \ + currentDate + \".txt\"\r\n        def filePath = Paths.get(folderPath,\
                \ fileName)\r\n\r\n        // 6️⃣ Timestamp por línea\r\n        String\
                \ timestamp = new SimpleDateFormat(\"HH:mm:ss.SSS\").format(new Date())\r\
                \n        String logLine = \"[\" + timestamp + \"] Nombre: \"+ nombre\
                \ +  System.lineSeparator()\r\n\r\n        // 7️⃣ Guardar con append\r\
                \n        if (Files.exists(filePath)) {\r\n            Files.write(filePath,\
                \ logLine.getBytes(StandardCharsets.UTF_8), StandardOpenOption.APPEND)\r\
                \n        } else {\r\n            Files.write(filePath, logLine.getBytes(StandardCharsets.UTF_8),\
                \ StandardOpenOption.CREATE)\r\n        }\r\n\r\n        // 8️⃣ Notificar\
                \ en consola SOAtest/Jenkins\r\n        Application.showMessage(\"\
                Respuesta almacenada en archivo diario: \" + filePath.toString())\r\
                \n\r\n    } catch (Exception e) {\r\n        Application.showMessage(\"\
                ERROR en guardarRespuesta(): \" + e.getMessage())\r\n    }\r\n}"
        hasMethodId: true
        methodId:
          $type: ScriptMethodIdentifier
          functionName: guardarRespuesta
          arguments:
          - java.lang.Object
          - com.parasoft.api.ScriptingContext
    writeInput: true
    inputType: InputUsable
    input:
      use: 1
      text:
        text: ""
        type: text/plain
      dataSource:
        columnName: fecha
  - $type: ToolTest
    name: Extension Tool 2
    testID: 2
    tool:
      $type: MethodTool
      dataSourceNames:
      - pokemon
      iconName: Method
      name: Extension Tool 2
      method:
        hasCode: true
        code:
          $type: ScriptCode
          input:
            useText: true
            textInput:
              $type: ScriptingTextInput
              text: "import com.parasoft.api.*\r\nimport java.nio.file.Files\r\nimport\
                \ java.nio.file.Paths\r\nimport java.nio.charset.StandardCharsets\r\
                \nimport java.nio.file.StandardOpenOption\r\nimport java.text.SimpleDateFormat\r\
                \n\r\n// ===============================\r\n// FUNCIÓN PRINCIPAL\r\
                \n// ===============================\r\nvoid guardarRespuesta(Object\
                \ input, ScriptingContext context) {\r\n\r\n    try {\r\n        //\
                \ 2️⃣ Fecha actual para archivo diario\r\n        String currentDate\
                \ = new SimpleDateFormat(\"yyyy-MM-dd\").format(new Date())\r\n\r\n\
                \        // 3️⃣ Ruta base para guardar archivos (MODIFICAR)\r\n  \
                \      String folderPath = \"C:/ParasoftResponses\"\r\n\r\n      \
                \  // 4️⃣ Crear carpeta si no existe\r\n        Files.createDirectories(Paths.get(folderPath))\r\
                \n\r\n        // 5️⃣ Nombre del archivo diario\r\n        def nombre\
                \ = context.getValue(\"nombre\")\r\n        String fileName = \"Pokemon\"\
                \ + currentDate + \".txt\"\r\n        def filePath = Paths.get(folderPath,\
                \ fileName)\r\n\r\n        // 6️⃣ Timestamp por línea\r\n        String\
                \ timestamp = new SimpleDateFormat(\"HH:mm:ss.SSS\").format(new Date())\r\
                \n        String logLine = \"[\" + timestamp + \"] Nombre: \"+ nombre\
                \ +  System.lineSeparator()\r\n\r\n        // 7️⃣ Guardar con append\r\
                \n        if (Files.exists(filePath)) {\r\n            Files.write(filePath,\
                \ logLine.getBytes(StandardCharsets.UTF_8), StandardOpenOption.APPEND)\r\
                \n        } else {\r\n            Files.write(filePath, logLine.getBytes(StandardCharsets.UTF_8),\
                \ StandardOpenOption.CREATE)\r\n        }\r\n\r\n        // 8️⃣ Notificar\
                \ en consola SOAtest/Jenkins\r\n        Application.showMessage(\"\
                Respuesta almacenada en archivo diario: \" + filePath.toString())\r\
                \n\r\n    } catch (Exception e) {\r\n        Application.showMessage(\"\
                ERROR en guardarRespuesta(): \" + e.getMessage())\r\n    }\r\n}"
        hasMethodId: true
        methodId:
          $type: ScriptMethodIdentifier
          functionName: guardarRespuesta
          arguments:
          - java.lang.Object
          - com.parasoft.api.ScriptingContext
    writeInput: true
    inputType: InputUsable
    input:
      use: 1
      text:
        text: ""
        type: text/plain
      dataSource:
        columnName: fecha
