---
parasoftVersion: 2025.2.0
productVersion: 10.7.3
schemaVersion: 5
suite:
  $type: TestSuite
  name: Test Suite
  hasEnvironmentConfig: true
  environmentConfig:
    environments:
    - variables:
      - name: url
        value: https://postman-echo.com
      name: QA postman
      active: true
    - variables:
      - name: url
        value: https://postman-echo-pre.com
      name: PRE postaman
  lastModifiedBy: arami
  authentications:
  - $type: BasicAuthentication
    name: Basic
    dataSourceNames:
    - datoEntrada
    username:
      fixedValue:
        $type: StringTestValue
        username: adnin
    password:
      fixedValue:
        $type: PasswordTestValue
        password: AwAAABhFYVRBNk9nRktLcTBoNWc0dHQzNHhnPT0=
  - $type: OAuth2Authentication
    name: OAuth 2.0
    dataSourceNames:
    - datoEntrada
    config:
      codeVerifier:
        values:
        - $type: AutomaticValue
        - $type: ScriptedValue
        fixedValue:
          $type: StringTestValue
        selectedIndex: 0
      grantType: 2
      redirectURI:
        values:
        - $type: OAuth2CallBackURLValue
        - $type: ScriptedValue
        fixedValue:
          $type: StringTestValue
        selectedIndex: 0
      tokenURI:
        values:
        - $type: ScriptedValue
        fixedValue:
          $type: StringTestValue
          tokenURI: https://demo.duendesoftware.com/connect/token
      clientID:
        values:
        - $type: ScriptedValue
        fixedValue:
          $type: StringTestValue
          clientID: m2m
      clientSecret:
        values:
        - $type: ScriptedValue
        fixedValue:
          $type: PasswordTestValue
          password: AwAAABhvcVljNWNTYm4xOWwwTHpWdDMvejlRPT0=
      scope:
        values:
        - $type: ScriptedValue
        fixedValue:
          $type: StringTestValue
          scope: api
  testLogicVariables:
  - $type: TestLogicString
    name: nombre
    value:
      $type: TestLogicVariableString
      originalValue: Andrea
      value: Andrea
  dataSources:
  - id: ds_-1199627535_1772041938807_446138230
    impl:
      $type: TableDataSource
      model:
        columnIdentifiers:
        - job
        rows:
        - - QA Automation
    name: datoEntrada
    useAllRows: true
  tests:
  - $type: RESTClientToolTest
    name: REST Client
    testID: 1
    tool:
      $type: RESTClient
      dataSourceNames:
      - datoEntrada
      iconName: RESTClient
      name: REST Client
      outputTools:
      - $type: GenericAssertionTool
        dataSourceNames:
        - datoEntrada
        iconName: XMLAssertor
        name: JSON Assertor
        wrappedTool:
          $type: XMLAssertionTool
          dataSourceNames:
          - datoEntrada
          iconName: XMLAssertor
          name: XML Assertor
          assertions:
          - $type: RegexAssertion
            timestamp: 1771968083767
            name: Regular Expression Assertion
            extractEntireElement: true
            Assertion_XPath: /root/url/string()
            value:
              name: Regular Expression Assertion
              value:
                fixedValue:
                  $type: StringTestValue
                  value: ^https?:\/\/postman-echo\.com\/post$
          message:
            $type: ExpectedXMLMessage
            message: true
        conversionStrategy:
          dataFormatName: JSON
          conversionStrategyId: JSON
          conversionStrategyClassName: com.parasoft.xml.convert.json.JsonConversionStrategy
      - $type: GenericDataBank
        dataSourceNames:
        - datoEntrada
        iconName: XMLDataBank
        name: JSON Data Bank
        wrappedTool:
          $type: XMLtoDataSource
          dataSourceNames:
          - datoEntrada
          iconName: XMLDataBank
          name: XML Data Bank
          canonicalizeOutput: true
          xmlMessage: true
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
                  _id: 1
                required: true
              name: anonymous
              compositor: true
              compositorObj:
                $type: AllCompositor
                types:
                - $type: ElementType
                  minOccurs: 0
                  nillable: true
                  localName: name
                  bodyType:
                    $type: ComplexType
                    _id: 2
                    attributes:
                    - ns: ""
                      name: type
                      fixed: string
                      contentType:
                        $type: StringType
                        _ref: 1
                    isAbstract: true
                    content: true
                    contentObj:
                      $type: StringType
                      _ref: 1
                    namespace: urn:parasoft:json
                    name: String
                - $type: ElementType
                  minOccurs: 0
                  nillable: true
                  localName: job
                  bodyType:
                    $type: ComplexType
                    _ref: 2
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
                  values:
                  - $type: ElementValue
                    replacedColumn: ""
                    values:
                    - $type: ComplexValue
                      replacedColumn: ""
                      allowArrayExclude: true
                      attributes:
                      - replacedColumn: ""
                        value:
                          $type: StringValue
                          replacedColumn: ""
                          value: string
                      contentValue: true
                      contentValueObj:
                        $type: StringValue
                        replacedColumn: ""
                        mode: 3
                        columnName: nombre
                        value: Andrea
                  - $type: ElementValue
                    replacedColumn: ""
                    values:
                    - $type: ComplexValue
                      replacedColumn: ""
                      allowArrayExclude: true
                      attributes:
                      - replacedColumn: ""
                        value:
                          $type: StringValue
                          replacedColumn: ""
                          value: string
                      contentValue: true
                      contentValueObj:
                        $type: StringValue
                        replacedColumn: ""
                        mode: 3
                        columnName: job
                        value: QA Automation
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
          HTTPClient_Endpoint: "${url}/post"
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
                  method: POST
            protocol: 1
            keepAlive1_1:
              bool: true
          - $type: HTTPClientHTTPProperties
            followRedirects:
              bool: true
            common:
              method:
                values:
                - $type: ScriptedValue
                fixedValue:
                  $type: HTTPMethodTestValue
                  method: POST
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
          MessagingClient_LiteralMessage: |
            {
              "name": "Andrea",
              "job": "QA Automation"
            }
          type: application/json
      mode: Form JSON
      literalQuery:
        isPropertiesRef: true
      literalPath:
        pathElements:
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: post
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
      - datoEntrada
      iconName: RESTClient
      name: REST Client 2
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
          HTTPClient_Endpoint: https://httpbin.org/basic-auth/user/pass
      transportProperties:
        manager:
          protocol: 1
          properties:
          - $type: HTTPClientHTTPProperties
            followRedirects:
              bool: true
            common:
              auth:
                useDefault: false
                customType: 1
              method:
                values:
                - $type: ScriptedValue
                fixedValue:
                  $type: HTTPMethodTestValue
                  method: GET
              httpHeaders:
                properties:
                - name: Authorization
                  value:
                    values:
                    - $type: ScriptedValue
                    fixedValue:
                      $type: StringTestValue
                      value: Basic dXNlcjpwYXNz
                mode: 1
            protocol: 1
            keepAlive1_1:
              bool: true
          - $type: HTTPClientHTTPProperties
            followRedirects:
              bool: true
            common:
              auth:
                useDefault: false
                customType: 1
              method:
                values:
                - $type: ScriptedValue
                fixedValue:
                  $type: HTTPMethodTestValue
                  method: GET
              httpHeaders:
                properties:
                - name: Authorization
                  value:
                    values:
                    - $type: ScriptedValue
                    fixedValue:
                      $type: StringTestValue
                      value: Basic dXNlcjpwYXNz
                mode: 1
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
      mode: Literal
      literalQuery:
        isPropertiesRef: true
      literalPath:
        pathElements:
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: basic-auth
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: user
        - values:
          - $type: ScriptedValue
          fixedValue:
            $type: StringTestValue
            value: pass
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
    name: REST Client 3
    testID: 3
    tool:
      $type: RESTClient
      dataSourceNames:
      - datoEntrada
      iconName: RESTClient
      name: REST Client 3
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
          HTTPClient_Endpoint: https://demo.duendesoftware.com/api/test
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
            value: test
      resourceMethod:
        httpMethod: GET
      baseUrl:
        values:
        - $type: ScriptedValue
        - $type: WadlTestValue
        fixedValue:
          $type: StringTestValue
        selectedIndex: 1
