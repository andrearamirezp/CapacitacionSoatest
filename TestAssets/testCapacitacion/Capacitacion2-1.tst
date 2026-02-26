---
parasoftVersion: 2025.2.0
productVersion: 10.7.3
schemaVersion: 3
suite:
  $type: TestSuite
  name: Test Suite
  hasEnvironmentConfig: true
  environmentConfig:
    environments:
    - variables:
      - name: QA
        value: urlQA
      name: QA
    - variables:
      - name: PRE
        value: urlPRE
      name: Preproduccion
      active: true
  lastModifiedBy: arami
  performance:
    groups:
    - name: CelsiusToFahrenheit
    - id: 1
      name: FahrenheitToCelsius
    - id: 1
      name: CelsiusToFahrenheit
    - id: 2
      name: FahrenheitToCelsius
  notes: |-
    Created from: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
    Timestamp: 2026-02-20 12:20:49
  tests:
  - $type: TestSuite
    name: TempConvertSoap
    testID: 1
    soapClientOptions:
      wsdlEndpointOptions:
        wsdl:
          useDefault: false
          wsdl: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        endpoint:
          useDefault: false
          endpoint: http://www.w3schools.com/xml/tempconvert.asmx
      soap:
        soapVersion:
          useDefault: false
    tests:
    - $type: SOAPRPCToolTest
      name: CelsiusToFahrenheit
      testID: 3
      performanceGroup: 0
      tool:
        $type: SOAPRPCTool
        iconName: SOAPClient
        name: CelsiusToFahrenheit
        hasServiceInfo: true
        serviceInfo:
          serviceDescriptor:
            $type: StandardServiceDescriptor
            location: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        soapResponse:
          $type: SOAPOutputProviderImpl
        notes: Test client for operation "CelsiusToFahrenheit" in "https://www.w3schools.com/xml/tempconvert.asmx?WSDL".
        wsdlProperties:
          wsdlURL:
            SOAPClient_WSDLLocation: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        endpointProperties:
          defaultEndpoint:
            $type: DefaultEndpointType
          uddiEndpoint:
            $type: UDDIEndpointType
          customEndpoint:
            $type: CustomEndpointType
            customEndpoint:
              SOAPClient_CustomEndpoint: http://www.w3schools.com/xml/tempconvert.asmx
          wsdlEndpoint:
            $type: WsdlEndpointType
            wsdlEndpoint:
              value: http://www.w3schools.com/xml/tempconvert.asmx
        mimeOutputProvider:
          $type: MIMEOutputProvider
          attachmentOutputProvider:
            menuName: Attachment
            name: Response Attachment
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
            menuName: SOAP Envelope
            name: Request SOAP Envelope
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
        callContainer:
          transportProperties:
            manager:
              protocol: 1
              properties:
              - $type: SoapClientHTTPProperties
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
                soapAction:
                  soapAction:
                    fixedValue:
                      $type: StringTestValue
                      soapAction: https://www.w3schools.com/xml/CelsiusToFahrenheit
                  sendSoapAction: true
            messageExchangePattern:
              inverted: true
          soapCall: true
          soapCallObj:
            soapMethod: true
            soapMethodObj:
              soapParameters:
              - value:
                  $type: ElementValue
                  writeType: true
                  type:
                    $type: ElementType
                    namespace: https://www.w3schools.com/xml/
                    localName: CelsiusToFahrenheit
                    bodyType:
                      $type: ComplexType
                      namespace: https://www.w3schools.com/xml/
                      name: anonymous
                      compositor: true
                      compositorObj:
                        $type: SequenceCompositor
                        types:
                        - $type: ElementType
                          minOccurs: 0
                          namespace: https://www.w3schools.com/xml/
                          localName: Celsius
                          bodyType:
                            $type: StringType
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
                          values:
                          - $type: ElementValue
                            replacedColumn: ""
                            values:
                            - $type: StringValue
                              replacedColumn: ""
                              allowArrayExclude: true
                              value: 24
                name: parameters
              beautify: false
              longName: CelsiusToFahrenheit
              portTypeNamespace: https://www.w3schools.com/xml/
              styleUseProperties:
                targetObjectURI: https://www.w3schools.com/xml/
                encodingStyleURI: null
              portTypeName: TempConvertSoap
              serviceAddress:
                $type: SOAPServiceAddress
                portName: TempConvertSoap
                address: http://www.w3schools.com/xml/tempconvert.asmx
              returnParam: true
              returnParamObj:
                value:
                  $type: ElementValue
                  writeType: true
                  type:
                    $type: ElementType
                    namespace: https://www.w3schools.com/xml/
                    localName: CelsiusToFahrenheitResponse
                    bodyType:
                      $type: ComplexType
                      namespace: https://www.w3schools.com/xml/
                      name: anonymous
                      compositor: true
                      compositorObj:
                        $type: SequenceCompositor
                        types:
                        - $type: ElementType
                          minOccurs: 0
                          namespace: https://www.w3schools.com/xml/
                          localName: CelsiusToFahrenheitResult
                          bodyType:
                            $type: StringType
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
                          values:
                          - $type: ElementValue
                            replacedColumn: ""
                name: parameters
              methodName: CelsiusToFahrenheit
              soapAction: https://www.w3schools.com/xml/CelsiusToFahrenheit
              returnType: "{https://www.w3schools.com/xml/}CelsiusToFahrenheitResponse"
            inputMode: 1
            inputUsable: true
            literal:
              use: 1
              text:
                SOAPClient_LiteralMessage: <?xml version="1.0" encoding="UTF-8"?><SOAP-ENV:Envelope
                  xmlns:SOAP-ENV="http://schemas.xmlsoap.org/soap/envelope/" xmlns:xsd="http://www.w3.org/2001/XMLSchema"
                  xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"><SOAP-ENV:Body><CelsiusToFahrenheit
                  xmlns="https://www.w3schools.com/xml/"/></SOAP-ENV:Body></SOAP-ENV:Envelope>
                type: text/xml
            userMethod: true
            xmlBuilder: true
            formXML:
              rootNodeExists: true
              rootNode:
                $type: XMLElementNode
                value: ""
                name: Envelope
                namespace: true
                prefix: SOAP-ENV
                uri: http://schemas.xmlsoap.org/soap/envelope/
                childNodes:
                - $type: XMLNamespaceNode
                  prefix: SOAP-ENV
                  uri: http://schemas.xmlsoap.org/soap/envelope/
                - $type: XMLNamespaceNode
                  prefix: xsd
                  uri: http://www.w3.org/2001/XMLSchema
                - $type: XMLNamespaceNode
                  prefix: xsi
                  uri: http://www.w3.org/2001/XMLSchema-instance
                - $type: XMLElementNode
                  value: ""
                  name: Body
                  namespace: true
                  prefix: SOAP-ENV
                  uri: http://schemas.xmlsoap.org/soap/envelope/
                  childNodes:
                  - $type: XMLElementNode
                    value: ""
                    name: CelsiusToFahrenheit
                    namespace: true
                    prefix: ""
                    uri: https://www.w3schools.com/xml/
                    childNodes:
                    - $type: XMLNamespaceNode
                      prefix: ""
                      uri: https://www.w3schools.com/xml/
        responseFormat: 2
        mimeType: text/plain
    - $type: SOAPRPCToolTest
      name: FahrenheitToCelsius
      testID: 2
      performanceGroup: 1
      tool:
        $type: SOAPRPCTool
        iconName: SOAPClient
        name: FahrenheitToCelsius
        hasServiceInfo: true
        serviceInfo:
          serviceDescriptor:
            $type: StandardServiceDescriptor
            location: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        soapResponse:
          $type: SOAPOutputProviderImpl
        notes: Test client for operation "FahrenheitToCelsius" in "https://www.w3schools.com/xml/tempconvert.asmx?WSDL".
        wsdlProperties:
          wsdlURL:
            SOAPClient_WSDLLocation: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        endpointProperties:
          defaultEndpoint:
            $type: DefaultEndpointType
          uddiEndpoint:
            $type: UDDIEndpointType
          customEndpoint:
            $type: CustomEndpointType
            customEndpoint:
              SOAPClient_CustomEndpoint: http://www.w3schools.com/xml/tempconvert.asmx
          wsdlEndpoint:
            $type: WsdlEndpointType
            wsdlEndpoint:
              value: http://www.w3schools.com/xml/tempconvert.asmx
        mimeOutputProvider:
          $type: MIMEOutputProvider
          attachmentOutputProvider:
            menuName: Attachment
            name: Response Attachment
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
            menuName: SOAP Envelope
            name: Request SOAP Envelope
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
        callContainer:
          transportProperties:
            manager:
              protocol: 1
              properties:
              - $type: SoapClientHTTPProperties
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
                soapAction:
                  soapAction:
                    fixedValue:
                      $type: StringTestValue
                      soapAction: https://www.w3schools.com/xml/FahrenheitToCelsius
                  sendSoapAction: true
            messageExchangePattern:
              inverted: true
          soapCall: true
          soapCallObj:
            soapMethod: true
            soapMethodObj:
              soapParameters:
              - value:
                  $type: ElementValue
                  writeType: true
                  type:
                    $type: ElementType
                    namespace: https://www.w3schools.com/xml/
                    localName: FahrenheitToCelsius
                    bodyType:
                      $type: ComplexType
                      namespace: https://www.w3schools.com/xml/
                      name: anonymous
                      compositor: true
                      compositorObj:
                        $type: SequenceCompositor
                        types:
                        - $type: ElementType
                          minOccurs: 0
                          namespace: https://www.w3schools.com/xml/
                          localName: Fahrenheit
                          bodyType:
                            $type: StringType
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
                          values:
                          - $type: ElementValue
                            replacedColumn: ""
                name: parameters
              beautify: false
              longName: FahrenheitToCelsius
              portTypeNamespace: https://www.w3schools.com/xml/
              styleUseProperties:
                targetObjectURI: https://www.w3schools.com/xml/
                encodingStyleURI: null
              portTypeName: TempConvertSoap
              serviceAddress:
                $type: SOAPServiceAddress
                portName: TempConvertSoap
                address: http://www.w3schools.com/xml/tempconvert.asmx
              returnParam: true
              returnParamObj:
                value:
                  $type: ElementValue
                  writeType: true
                  type:
                    $type: ElementType
                    namespace: https://www.w3schools.com/xml/
                    localName: FahrenheitToCelsiusResponse
                    bodyType:
                      $type: ComplexType
                      namespace: https://www.w3schools.com/xml/
                      name: anonymous
                      compositor: true
                      compositorObj:
                        $type: SequenceCompositor
                        types:
                        - $type: ElementType
                          minOccurs: 0
                          namespace: https://www.w3schools.com/xml/
                          localName: FahrenheitToCelsiusResult
                          bodyType:
                            $type: StringType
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
                          values:
                          - $type: ElementValue
                            replacedColumn: ""
                name: parameters
              methodName: FahrenheitToCelsius
              soapAction: https://www.w3schools.com/xml/FahrenheitToCelsius
              returnType: "{https://www.w3schools.com/xml/}FahrenheitToCelsiusResponse"
            inputMode: 1
        responseFormat: 2
        mimeType: text/plain
  - $type: TestSuite
    name: TempConvertSoap12
    testID: 4
    soapClientOptions:
      wsdlEndpointOptions:
        wsdl:
          useDefault: false
          wsdl: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        endpoint:
          useDefault: false
          endpoint: http://www.w3schools.com/xml/tempconvert.asmx
      soap:
        soapVersion:
          useDefault: false
          soapVersion: 1
    tests:
    - $type: SOAPRPCToolTest
      name: CelsiusToFahrenheit
      testID: 6
      performanceGroup: 1
      tool:
        $type: SOAPRPCTool
        iconName: SOAPClient
        name: CelsiusToFahrenheit
        hasServiceInfo: true
        serviceInfo:
          serviceDescriptor:
            $type: StandardServiceDescriptor
            location: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        soapResponse:
          $type: SOAPOutputProviderImpl
        notes: Test client for operation "CelsiusToFahrenheit" in "https://www.w3schools.com/xml/tempconvert.asmx?WSDL".
        wsdlProperties:
          wsdlURL:
            SOAPClient_WSDLLocation: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        endpointProperties:
          defaultEndpoint:
            $type: DefaultEndpointType
          uddiEndpoint:
            $type: UDDIEndpointType
          customEndpoint:
            $type: CustomEndpointType
            customEndpoint:
              SOAPClient_CustomEndpoint: http://www.w3schools.com/xml/tempconvert.asmx
          wsdlEndpoint:
            $type: WsdlEndpointType
            wsdlEndpoint:
              value: http://www.w3schools.com/xml/tempconvert.asmx
        mimeOutputProvider:
          $type: MIMEOutputProvider
          attachmentOutputProvider:
            menuName: Attachment
            name: Response Attachment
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
            menuName: SOAP Envelope
            name: Request SOAP Envelope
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
        callContainer:
          transportProperties:
            manager:
              protocol: 1
              properties:
              - $type: SoapClientHTTPProperties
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
                soapAction:
                  soapAction:
                    fixedValue:
                      $type: StringTestValue
                      soapAction: https://www.w3schools.com/xml/CelsiusToFahrenheit
                  sendSoapAction: true
            messageExchangePattern:
              inverted: true
          soapCall: true
          soapCallObj:
            soapMethod: true
            soapMethodObj:
              soapParameters:
              - value:
                  $type: ElementValue
                  writeType: true
                  hasReference: true
                  qnameAsString: https://www.w3schools.com/xml/:CelsiusToFahrenheit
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
                          values:
                          - $type: ElementValue
                            replacedColumn: ""
                name: parameters
              beautify: false
              longName: CelsiusToFahrenheit
              portTypeNamespace: https://www.w3schools.com/xml/
              styleUseProperties:
                targetObjectURI: https://www.w3schools.com/xml/
                encodingStyleURI: null
              useSOAP11: false
              portTypeName: TempConvertSoap
              serviceAddress:
                $type: SOAPServiceAddress
                portName: TempConvertSoap12
                address: http://www.w3schools.com/xml/tempconvert.asmx
              returnParam: true
              returnParamObj:
                value:
                  $type: ElementValue
                  writeType: true
                  hasReference: true
                  qnameAsString: https://www.w3schools.com/xml/:CelsiusToFahrenheitResponse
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
                          values:
                          - $type: ElementValue
                            replacedColumn: ""
                name: parameters
              methodName: CelsiusToFahrenheit
              soapAction: https://www.w3schools.com/xml/CelsiusToFahrenheit
              returnType: "{https://www.w3schools.com/xml/}CelsiusToFahrenheitResponse"
            inputMode: 1
        responseFormat: 2
        mimeType: text/plain
    - $type: SOAPRPCToolTest
      name: FahrenheitToCelsius
      testID: 5
      performanceGroup: 2
      tool:
        $type: SOAPRPCTool
        iconName: SOAPClient
        name: FahrenheitToCelsius
        hasServiceInfo: true
        serviceInfo:
          serviceDescriptor:
            $type: StandardServiceDescriptor
            location: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        soapResponse:
          $type: SOAPOutputProviderImpl
        notes: Test client for operation "FahrenheitToCelsius" in "https://www.w3schools.com/xml/tempconvert.asmx?WSDL".
        wsdlProperties:
          wsdlURL:
            SOAPClient_WSDLLocation: https://www.w3schools.com/xml/tempconvert.asmx?WSDL
        endpointProperties:
          defaultEndpoint:
            $type: DefaultEndpointType
          uddiEndpoint:
            $type: UDDIEndpointType
          customEndpoint:
            $type: CustomEndpointType
            customEndpoint:
              SOAPClient_CustomEndpoint: http://www.w3schools.com/xml/tempconvert.asmx
          wsdlEndpoint:
            $type: WsdlEndpointType
            wsdlEndpoint:
              value: http://www.w3schools.com/xml/tempconvert.asmx
        mimeOutputProvider:
          $type: MIMEOutputProvider
          attachmentOutputProvider:
            menuName: Attachment
            name: Response Attachment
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
            menuName: SOAP Envelope
            name: Request SOAP Envelope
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
        callContainer:
          transportProperties:
            manager:
              protocol: 1
              properties:
              - $type: SoapClientHTTPProperties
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
                soapAction:
                  soapAction:
                    fixedValue:
                      $type: StringTestValue
                      soapAction: https://www.w3schools.com/xml/FahrenheitToCelsius
                  sendSoapAction: true
            messageExchangePattern:
              inverted: true
          soapCall: true
          soapCallObj:
            soapMethod: true
            soapMethodObj:
              soapParameters:
              - value:
                  $type: ElementValue
                  writeType: true
                  hasReference: true
                  qnameAsString: https://www.w3schools.com/xml/:FahrenheitToCelsius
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
                          values:
                          - $type: ElementValue
                            replacedColumn: ""
                name: parameters
              beautify: false
              longName: FahrenheitToCelsius
              portTypeNamespace: https://www.w3schools.com/xml/
              styleUseProperties:
                targetObjectURI: https://www.w3schools.com/xml/
                encodingStyleURI: null
              useSOAP11: false
              portTypeName: TempConvertSoap
              serviceAddress:
                $type: SOAPServiceAddress
                portName: TempConvertSoap12
                address: http://www.w3schools.com/xml/tempconvert.asmx
              returnParam: true
              returnParamObj:
                value:
                  $type: ElementValue
                  writeType: true
                  hasReference: true
                  qnameAsString: https://www.w3schools.com/xml/:FahrenheitToCelsiusResponse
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
                          values:
                          - $type: ElementValue
                            replacedColumn: ""
                name: parameters
              methodName: FahrenheitToCelsius
              soapAction: https://www.w3schools.com/xml/FahrenheitToCelsius
              returnType: "{https://www.w3schools.com/xml/}FahrenheitToCelsiusResponse"
            inputMode: 1
        responseFormat: 2
        mimeType: text/plain
