---
parasoftVersion: 2025.2.0
productVersion: 10.7.3
schemaVersion: 3
suite:
  $type: TestSuite
  name: Test Suite
  hasEnvironmentConfig: true
  lastModifiedBy: arami
  testLogicVariables:
  - $type: TestLogicInteger
    name: limite
    value:
      $type: TestLogicVariableInteger
      originalValue: 3
      value: 3
  - $type: TestLogicString
    name: nombre
    value:
      $type: TestLogicVariableString
      originalValue: 0
      value: 0
  - $type: TestLogicString
    name: tipo
    value:
      $type: TestLogicVariableString
      originalValue: 0
      value: 0
  - $type: TestLogicString
    name: fecha
    value:
      $type: TestLogicVariableString
      originalValue: 0
      value: 0
  dataSources:
  - id: ds_-1950379430_1771599887587_793665589
    impl:
      $type: DbDataSource
      query: ""
      propertyName: ""
      account:
        local:
          $type: DbConfigSettings
          password: AwAAAAA=
          uri: jdbc:mysql://localhost:3306/capacitacionsoatest
          username: root
          driver: com.mysql.cj.jdbc.Driver
    name: pokemon
    useAllRows: true
  tests:
  - $type: RESTClientToolTest
    name: REST Client
    testID: 1
    tool:
      $type: RESTClient
      dataSourceNames:
      - pokemon
      iconName: RESTClient
      name: REST Client
      outputTools:
      - $type: GenericDataBank
        dataSourceNames:
        - pokemon
        iconName: XMLDataBank
        name: JSON Data Bank
        wrappedTool:
          $type: XMLtoDataSource
          dataSourceNames:
          - pokemon
          iconName: XMLDataBank
          name: XML Data Bank
          selectedXPaths:
          - elementOption: 1
            contentOption: 1
            XMLDataBank_ExtractXPath: "/root/results[1]/item[1]/name[1]/text()"
            mode: 1
          canonicalizeOutput: true
          xmlMessage: true
          virtualDSCreator:
            writableColumns:
            - testVariableName: nombre
              mode: 3
              customName: "Test 1: name"
        conversionStrategy:
          dataFormatName: JSON
          conversionStrategyId: JSON
          conversionStrategyClassName: com.parasoft.xml.convert.json.JsonConversionStrategy
      - $type: GenericAssertionTool
        dataSourceNames:
        - pokemones
        iconName: XMLAssertor
        name: JSON Assertor
        wrappedTool:
          $type: XMLAssertionTool
          dataSourceNames:
          - pokemones
          iconName: XMLAssertor
          name: XML Assertor
          assertions:
          - $type: HasChildrenAssertion
            timestamp: 1771598586163
            name: Has Children Assertion
            extractEntireElement: true
            Assertion_XPath: /root/results
            value:
              fixedValue:
                $type: BooleanFieldTestValue
                value: true
          message:
            $type: ExpectedXMLMessage
            message: true
        conversionStrategy:
          dataFormatName: JSON
          conversionStrategyId: JSON
          conversionStrategyClassName: com.parasoft.xml.convert.json.JsonConversionStrategy
      formJson:
        value:
          $type: ElementValue
          writeType: true
          type:
            $type: ElementType
            localName: root
            bodyType:
              $type: ComplexType
              attributes:
              - ns: ""
                name: type
                fixed: object
                contentType:
                  $type: StringType
                required: true
              name: rootType
              compositor: true
              compositorObj:
                $type: AllCompositor
          replacedColumn: ""
          values:
          - $type: ComplexValue
            replacedColumn: ""
            attributes:
            - replacedColumn: ""
              value:
                $type: StringValue
                replacedColumn: ""
                value: object
              useValue: true
            compositorValue: true
            compositorValueObj:
              replacedColumn: ""
              values:
                $type: CompositorValueSetCollectionSet
                set:
                - $type: CompositorValueSet
        elementTypeName: root
      jsonBuilder:
        hasValue: true
        value:
          $type: JSONObjectValue
          nameIsNull: true
      formInput:
        value:
          $type: ElementValue
          writeType: true
          type:
            $type: ElementType
            localName: ""
            bodyType:
              $type: ComplexType
              name: anonymous
              compositor: true
              compositorObj:
                $type: SequenceCompositor
          replacedColumn: ""
          values:
          - $type: ComplexValue
            replacedColumn: ""
            compositorValue: true
            compositorValueObj:
              replacedColumn: ""
              values:
                $type: CompositorValueSetCollectionSet
                set:
                - $type: CompositorValueSet
      constrainToSchema: false
      jmsMessageOutputProvider:
        $type: JMSMessageOutputProvider
        jmsOutputProviderRequest:
          $type: JMSOutputProvider
          name: Request Object
          menuName: Object
        jmsOutputProviderResponse:
          $type: JMSOutputProvider
          name: Response Message Object
          menuName: Message Object
      router:
        values:
        - $type: ScriptedValue
        fixedValue:
          $type: StringTestValue
          HTTPClient_Endpoint: "https://pokeapi.co/api/v2/pokemon?limit=${limite}&offset=0"
      urlParameters:
        properties:
        - name: limit
          value:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
            parameterizedValue:
              column: limite
            selectedIndex: -2
        - name: offset
          value:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
              value: 0
      transportProperties:
        manager:
          protocol: 1
          properties:
          - $type: HTTPClientHTTPProperties
            followRedirects:
              bool: true
            common:
              method:
                values:
                - $type: ScriptedValue
                fixedValue:
                  $type: HTTPMethodTestValue
                  method: GET
            protocol: 1
            keepAlive1_1:
              bool: true
        messageExchangePattern:
          inverted: true
      outputProviders:
        requestHeader:
          $type: HTTPNamedToolOutputProvider
          menuName: Transport Header
          name: Request Transport Header
        responseHeader:
          $type: HTTPNamedToolOutputProvider
          menuName: Transport Header
          name: Response Transport Header
        xmlRequestOutput:
          $type: NamedXMLToolOutputProvider
          menuName: Traffic
          name: Request Traffic
        trafficOutput:
          m_name: Traffic Stream
        objectOutput:
          $type: ObjectOutputProvider
          outputTools:
          - $type: TrafficViewer
            iconName: TrafficViewer
            name: Traffic Viewer
            showRequestHeaders: true
          name: Traffic Object
      literal:
        use: 1
        text:
          MessagingClient_LiteralMessage: ""
          type: application/json
      mode: Literal
      literalQuery:
        isPropertiesRef: true
      literalPath:
        pathElements:
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: api
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: v2
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: pokemon
      resourceMethod:
        httpMethod: GET
      baseUrl:
        values:
        - $type: ScriptedValue
        - $type: WadlTestValue
        fixedValue:
          $type: StringTestValue
        selectedIndex: 1
  - $type: RESTClientToolTest
    name: REST Client 2
    testID: 2
    tool:
      $type: RESTClient
      dataSourceNames:
      - pokemon
      iconName: RESTClient
      name: REST Client 2
      outputTools:
      - $type: GenericDataBank
        dataSourceNames:
        - pokemon
        iconName: XMLDataBank
        name: JSON Data Bank
        wrappedTool:
          $type: XMLtoDataSource
          dataSourceNames:
          - pokemon
          iconName: XMLDataBank
          name: XML Data Bank
          selectedXPaths:
          - elementOption: 1
            contentOption: 1
            XMLDataBank_ExtractXPath: "/root/types[1]/item[1]/type[1]/name[1]/text()"
            mode: 1
          - elementOption: 1
            contentOption: 1
            XMLDataBank_ExtractXPath: "/root/abilities[1]/item[1]/ability[1]/name[1]/text()"
            mode: 1
          canonicalizeOutput: true
          xmlMessage: true
          virtualDSCreator:
            writableColumns:
            - testVariableName: tipo
              mode: 3
              customName: "Test 2: name"
            - testVariableName: fecha
              customName: ability
        conversionStrategy:
          dataFormatName: JSON
          conversionStrategyId: JSON
          conversionStrategyClassName: com.parasoft.xml.convert.json.JsonConversionStrategy
      - $type: DataGeneratorTool
        dataSourceNames:
        - pokemon
        allowToolbar: false
        iconName: DataGeneratorTool
        name: Data Generator Tool
        generators:
        - $type: DateTimeGenerator
          input:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
            parameterizedValue:
              column: fecha
          inputFormat:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
              inputFormat: yyyy-MM-dd
          inputTimeZone:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
              inputTimeZone: America/Los_Angeles
          inputLocale:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
              inputLocale: sq_XK
          outputFormat:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
              outputFormat: yyyy-MM-dd
          outputTimeZone:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
              outputTimeZone: Asia/Famagusta
          outputLocale:
            values:
            - $type: ScriptedValue
            fixedValue:
              $type: StringTestValue
              outputLocale: de_AT
          name: Date/Time
        virtualDSCreator:
          writableColumns:
          - testVariableName: fecha
            mode: 3
            customName: "Test 2: Date/Time"
      formJson:
        value:
          $type: ElementValue
          writeType: true
          hasReference: true
          qnameAsString: :root
          replacedColumn: ""
          values:
          - $type: ComplexValue
            replacedColumn: ""
            attributes:
            - replacedColumn: ""
              value:
                $type: StringValue
                replacedColumn: ""
                value: object
              useValue: true
            compositorValue: true
            compositorValueObj:
              replacedColumn: ""
              values:
                $type: CompositorValueSetCollectionSet
                set:
                - $type: CompositorValueSet
        elementTypeName: root
      jsonBuilder:
        hasValue: true
        value:
          $type: JSONObjectValue
          nameIsNull: true
      formInput:
        value:
          $type: ElementValue
          writeType: true
          hasReference: true
          qnameAsString: ":"
          replacedColumn: ""
          values:
          - $type: ComplexValue
            replacedColumn: ""
            compositorValue: true
            compositorValueObj:
              replacedColumn: ""
              values:
                $type: CompositorValueSetCollectionSet
                set:
                - $type: CompositorValueSet
      constrainToSchema: false
      jmsMessageOutputProvider:
        $type: JMSMessageOutputProvider
        jmsOutputProviderRequest:
          $type: JMSOutputProvider
          name: Request Object
          menuName: Object
        jmsOutputProviderResponse:
          $type: JMSOutputProvider
          name: Response Message Object
          menuName: Message Object
      router:
        values:
        - $type: ScriptedValue
        fixedValue:
          $type: StringTestValue
          HTTPClient_Endpoint: "https://pokeapi.co/api/v2/pokemon/${nombre}"
      transportProperties:
        manager:
          protocol: 1
          properties:
          - $type: HTTPClientHTTPProperties
            followRedirects:
              bool: true
            common:
              method:
                values:
                - $type: ScriptedValue
                fixedValue:
                  $type: HTTPMethodTestValue
                  method: GET
            protocol: 1
            keepAlive1_1:
              bool: true
        messageExchangePattern:
          inverted: true
      outputProviders:
        requestHeader:
          $type: HTTPNamedToolOutputProvider
          menuName: Transport Header
          name: Request Transport Header
        responseHeader:
          $type: HTTPNamedToolOutputProvider
          menuName: Transport Header
          name: Response Transport Header
        xmlRequestOutput:
          $type: NamedXMLToolOutputProvider
          menuName: Traffic
          name: Request Traffic
        trafficOutput:
          m_name: Traffic Stream
        objectOutput:
          $type: ObjectOutputProvider
          outputTools:
          - $type: TrafficViewer
            iconName: TrafficViewer
            name: Traffic Viewer
            showRequestHeaders: true
            showResponseHeaders: true
          name: Traffic Object
      literal:
        use: 1
        text:
          MessagingClient_LiteralMessage: ""
          type: application/json
        dataSource:
          columnName: limite
      mode: Literal
      literalQuery:
        isPropertiesRef: true
      literalPath:
        pathElements:
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: api
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: v2
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: pokemon
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
          parameterizedValue:
            column: nombre
          selectedIndex: -2
      resourceMethod:
        httpMethod: GET
      baseUrl:
        values:
        - $type: ScriptedValue
        - $type: WadlTestValue
        fixedValue:
          $type: StringTestValue
        selectedIndex: 1
  - $type: ToolTest
    name: DB Tool
    enabled: false
    testID: 3
    tool:
      $type: DbTool
      dataSourceNames:
      - pokemon
      iconName: DBTool
      name: DB Tool
      magicToken:
        fixedValue:
          $type: StringTestValue
          value: GO
      outputProviders:
        xmlRequestOutput:
          $type: NamedXMLToolOutputProvider
          name: SQL Query
        xmlResponseOutput:
          $type: NamedXMLToolOutputProvider
          name: Results as XML
        objectOutput:
          $type: ObjectOutputProvider
          outputTools:
          - $type: TrafficViewer
            iconName: TrafficViewer
            name: Traffic Viewer
            showRequestHeaders: true
            showResponseHeaders: true
          name: Traffic Object
      sqlQuery:
        fixedValue:
          $type: StringTestValue
          useMultipleLines: true
          value: |-
            INSERT INTO pokemon (nombre,tipo,fecha)
            VALUES ('${nombre}','${tipo}','${fecha}');
      failOnSQLException: true
      account:
        local:
          $type: DbConfigSettings
          uri: jdbc:mysql://localhost:3306/capacitacionsoatest
          username: root
          driver: com.mysql.jdbc.Driver
  - $type: ToolTest
    name: Extension Tool
    testID: 4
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
        columnName: ability
