- [appAddLogType](#appAddLogType)
- [appGetLogTarget](#appGetLogTarget)
- [appGetLogTypes](#appGetLogTypes)
- [appGetNetworkTrafficLogFilters](#appGetNetworkTrafficLogFilters)
- [appLogMsg](#appLogMsg)
>
- [appRemoveLogType](#appRemoveLogType)
- [appSetLogTarget](#appSetLogTarget)
- [appSetLogTypes](#appSetLogTypes)
- [appSetNetworkTrafficLogFilters](#appSetNetworkTrafficLogFilters)


<br>

## <a name="appAddLogType"></a>appAddLogType

**Type**: command

**Syntax**: `appAddLogType <pType>`

**Summary**: Start logging a specific message type.

**Returns**: Empty

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pType` |  `developer`, `network`, `msg`, `extensions`. |

<br>

## <a name="appGetLogTarget"></a>appGetLogTarget

**Type**: function

**Syntax**: `appGetLogTarget()`

**Summary**: Returns the current target where log messages are sent.

**Returns**: empty, `console`, <filename>, or field reference

<br>

## <a name="appGetLogTypes"></a>appGetLogTypes

**Type**: function

**Syntax**: `appGetLogTypes()`

**Summary**: Returns the types of messages that are being logged.

**Returns**: Comma-delimited list

<br>

## <a name="appGetNetworkTrafficLogFilters"></a>appGetNetworkTrafficLogFilters

**Type**: function

**Syntax**: `appGetNetworkTrafficLogFilters()`

**Summary**: Returns the list of filters that are being applied to libURL messages.

<br>

## <a name="appLogMsg"></a>appLogMsg

**Type**: command

**Syntax**: `appLogMsg <pMsg>`

**Summary**: Logs a message. The message is of type `developer`.

**Returns**: Error message

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pMsg` |  The message to log. |

<br>

## <a name="appRemoveLogType"></a>appRemoveLogType

**Type**: command

**Syntax**: `appRemoveLogType <pType>`

**Summary**: Stop logging a specific message type.

**Returns**: Empty

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pType` |  `developer`, `network`, `msg`, `extensions`. |

<br>

## <a name="appSetLogTarget"></a>appSetLogTarget

**Type**: command

**Syntax**: `appSetLogTarget <pTarget>`

**Summary**: Sets the field where log messages will be sent.

**Returns**: Empty

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pTarget` |  `console`, <filename>, or field reference (e.g. <the long id field>). |

**Description**:

You can target the "console", a file, or a field. "console" writes the log message to `stdout`.

<br>

## <a name="appSetLogTypes"></a>appSetLogTypes

**Type**: command

**Syntax**: `appSetLogTypes <pTypes>`

**Summary**: Set the type of messages to log.

**Returns**: Empty

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pTypes` |  A comma-delimited list of types to log. `developer`, `network`, `msg`, `extensions`. |

**Description**:

Use this command to filter the types of messages that are logged.

`developer`: Any message logged using `appLogMsg`.
`network`: Messages logged by libURL.
`msg`: Any `put` statements that do not have a target. E.g. `put "testing"`
`extensions`: Messages logged by an extension using the `log` command in LiveCode Builder.

<br>

## <a name="appSetNetworkTrafficLogFilters"></a>appSetNetworkTrafficLogFilters

**Type**: command

**Syntax**: `appSetNetworkTrafficLogFilters <pFilters>`

**Summary**: Registers regex filters that will be appliedd to libURL messages that are logged.

**Returns**: Empty

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pFilters` |  A CR-delimited list of filters to apply to libURL messages. Each line is a tab-delimited list where item 1 is a regex pattern and item 2 is the value to use as a replacement. |

**Description**:

You can set network traffic log filters to remove sensitive data from logs that you generate.



