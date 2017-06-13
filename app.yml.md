## Overview

The `app.yml` file is a [YAML](https://en.wikipedia.org/wiki/YAML) file that describes the configuration settings for your application. This file sits alongside the `standalone.livecode` and `app.livecodescript` stack files in [your app folder](Your-App-Folder).

The framework uses the configuration settings in `app.yml` when loading your application into the LiveCode IDE as well as when packaging your application for distribution. In the `app.yml` file you can load UI stacks, libraries, helpers, backscripts, and frontscripts from any location on your computer, even the LiveCode User Extensions folder. When your application is packaged all of the necessary resources are brought together to build the final application.

## Levure Settings

Below you will find a listing of properties that Levure looks for in the `app.yml` file. 

**IMPORTANT:** Make sure you use 2 spaces for each indentation level in the YAML file.

```
name:
version: x[.x[.x]]
build: [x]
encrypt stacks: true|false [If true then create an .env file alongside the app.yml file with PASSWORD=YOUR_PASSWORD_HERE in it. Don't commit the .env file to your version control repository.]
multiple instances: true|false
relaunch in background: true|false
creator code: [app creator code registered with Apple]
application data folder:
  user:
    default: [relative path to your app data folder within the standard user data folder on the computer]
    macos: [you can optionally customize the folder on a per-platform basis]
    windows:
    linux:
    ios:
    android:
  shared:
    default: [relative path to your app data folder within the standard shared data folder on the computer]
    macos: [you can optionally customize the folder on a per-platform basis]
    windows:
    linux:
preferences filename:
  user:
    default: [optional default user preferences file name]
    macos: [com.mycompany.myapplication]
    windows: [MyApplication Preferences or com.mycompany.myapplication]
    linux: [MyApplication Preferences or com.mycompany.myapplication]
    ios: [com.mycompany.myapplication]
    android: [com.mycompany.myapplication]
  shared:
    default: [optional default shared preferences file name]
    macos: [com.mycompany.myapplication]
    windows: [MyApplication Preferences or com.mycompany.myapplication]
    linux: [MyApplication Preferences or com.mycompany.myapplication]
ui:
  - filename: [relative path to a specific `ui` folder or a stack file within `ui` folder]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for this stack]
  - folder: [path to folder containing `ui` components]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for all stacks in the folder]
libraries:
  - filename: [relative path to stack file within libraries folder]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for this stack]
  - folder: [relative path a folder with library stack files]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for all stacks in the folder]
  ...
frontscripts:
  - filename: [relative path to stack file within frontscripts folder]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for this stack]
  - folder: [relative path a folder with frontscript stack files]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for all stacks in the folder]
  ...
backscripts:
  - filename: [relative path to stack file within backscript folder]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for this stack]
  - folder: [relative path a folder with backscript stack files]
    encrypt: true|false [optional that can override the `encrypt stacks` setting for all stacks in the folder]
  ...
helpers:
  - filename: [relative path to folder containing helper]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for this stack]
  - folder: [relative path a folder with helper folders]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for all stacks in the folder]
  ...
behaviors:
  - filename: [relative path to stack file within behaviors folder]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for this stack]
  - folder: [relative path a folder with behavior stack files]
    encrypt: true|false [optional parameter that can override the `encrypt stacks` setting for all stacks in the folder]
  ...
extensions:
  - filename: [relative path to .lcm extension file]
  - folder: [relative path to folder containing .lcm extensions]
  ...
build folder: [relative path to your distribution builds folder. default is ../builds]
build profiles:
  all profiles:
    post build script: [relative path to LiveCode file that will be run post build]
    certificates:
      macos:
        name: [name of certificate to sign OS X applications with]
    copy files:
      all platforms:
        - filename: [relative path to file or folder that should be copied to build folder]
          destination: [relative destination folder without build folder]
        ...
      macos:
        ...
      windows:
        ...
      linux:
        ...
      ios:
        ...
      android:
        ...
    root auto update url: [URL where updates to your application can be found]
  development:
  beta:
  release:
```

<br>

## encrypt stacks

* [Learn about encrypting and unencrypting your application stacks](How-do-I-use-password-protection-for-my-application-stacks%3F)

## multiple instances / relaunch in background (Windows only)

Set `multiple instances` to `true` if you want your application to support multiple instances when it is relaunched. If `multiple instances` is `false` and you don't want the defaultStack to come forward when the user relaunches the application then set `relaunch in background` to true. 

When the `relaunch` message is processed by the levure standalone, a `RelaunchApplication` message will be dispatched to the `app` stack. If your application requires any special logic for bringing windows forward then it should be handled here. If any command line parameters are passed to `relaunch` then the `ProcessCommandLineParameters` message will be dispatched to the `app` stack as well.

## application data folder

* [Learn about setting up your application data folder](How-do-I-configure-my-application-data-storage-locations%3F)

## preferences filename

* [Learn about setting up your preferences](preferences)

## copy files

* [Learn about including additional files and folders in your application builds](How-do-I-include-additional-files-and-folders-in-my-application-builds%3F)

## Additional Properties

The properties defined in the `app.yml` file can be expanded beyond those listed above. For example, Helpers that you include with your application may use the `app.yml` file to store configuration information. You can also add properties specific to your application to the `app.yml` file. You can access the properties by using the `levureAppGet(pProp)` function. 

Note that if you try to access a property using `levureAppGet()` and that property is not defined in the `app.yml` file then an error will be thrown.