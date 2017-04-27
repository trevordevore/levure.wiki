- [appGetDefaultPrefs](#appGetDefaultPrefs)
- [appGetPref](#appGetPref)
- [appGetPreferenceFile](#appGetPreferenceFile)
- [appPrefIsSet](#appPrefIsSet)
- [appReloadPrefs](#appReloadPrefs)
>
- [appResetPrefs](#appResetPrefs)
- [appSavePrefs](#appSavePrefs)
- [appSetPref](#appSetPref)


<br>

## <a name="appGetDefaultPrefs"></a>appGetDefaultPrefs

**Type**: function

**Syntax**: `appGetDefaultPrefs(<pUserOrShared>)`

**Summary**: Returns the entire array of default preferences.

**Returns**: Array representing YAML configuration store in `prefs.yml` and `prefs_shared.yml`

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pUserOrShared` |  Preferences category. "user" or "shared". Default is "user". |

<br>

## <a name="appGetPref"></a>appGetPref

**Type**: function

**Syntax**: `appGetPref(<pKey>,<pUserOrShared>)`

**Summary**: Gets an application preference.

**Returns**: value

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pKey` |  Name of preference to get. |
| `pUserOrShared` |  Preferences category. "user" or "shared". Default is "user". |

<br>

## <a name="appGetPreferenceFile"></a>appGetPreferenceFile

**Type**: function

**Syntax**: `appGetPreferenceFile(<pUserOrShared>)`

**Summary**: Returns the file where preferences are stored.

**Returns**: Filename or empty

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pUserOrShared` |  Preferences category. "user" or "shared". Default is "user". |

**Description**:

Returns the filename of the preference file. If an external is being used on OS X
then empty will be returned.


<br>

## <a name="appPrefIsSet"></a>appPrefIsSet

**Type**: function

**Syntax**: `appPrefIsSet(<pKey>,<pUserOrShared>)`

**Summary**: Checks if a preference has been set on the computer the application is running on.

**Returns**: true/false

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pKey` |  Name of preference to check. |
| `pUserOrShared` |  Preferences category. "user" or "shared". Default is "user". |

<br>

## <a name="appReloadPrefs"></a>appReloadPrefs

**Type**: command

**Syntax**: `appReloadPrefs <pUserOrShared>`

**Summary**: Reloads preferences from the file on disk.

**Returns**: Empty

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pUserOrShared` |  Preferences category. "user" or "shared". Default is "user". |

**Description**:

This handler will clear out any values that are stored internally and reloads
preferences from the file on disk.

Note that this command does nothing on OS X which handles preferences using Cocoa
APIs.


<br>

## <a name="appResetPrefs"></a>appResetPrefs

**Type**: command

**Syntax**: `appResetPrefs <pUserOrShared>`

**Summary**: Resets all values in in preferences to empty.

**Returns**: Empty

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pUserOrShared` |  Preferences category. "user" or "shared". Default is "user". |

**Description**:

Use this handler if you would like to reset all preferences to their default values as defined
in `prefs.yml` and `prefs_shared.yml`.

Note that on OS X this command currently does not work.


<br>

## <a name="appSavePrefs"></a>appSavePrefs

**Type**: command

**Syntax**: `appSavePrefs <pUserOrShared>`

**Summary**: Saves preferences to disk.

**Returns**: Error message

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pUserOrShared` |  Preferences category. "user" or "shared". Default is "user". |

**Description**:

When setting preferences the preference is updated in memory. To permanently
store changes on disk use this command.


<br>

## <a name="appSetPref"></a>appSetPref

**Type**: command

**Syntax**: `appSetPref <pKey>,<pValue>,<pUserOrShared>,<pType>`

**Summary**: Sets an application preference.

**Returns**: error message

**Parameters**:

| Name | Description |
|:---- |:----------- |
| `pKey` |  Name of preference to set. |
| `pValue` |  Value to set preference to. This can be a string or an array. |
| `pUserOrShared` |  Preferences category. "user" or "shared". Default is "user". |
| `pType` |  Pass in "binary" to force pref to be stored as binary (OS X). By default if value contains NULL then it will be stored as binary. |



