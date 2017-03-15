The `app.yml` file is a YAML file that describes the configuration settings for your application. This file sits alongside the `standalone.livecode` and `app.livecodescript` stack files in [your app folder](Your-App-Folder).

The framework uses the configuration settings in `app.yml` when loading your application into the LiveCode IDE as well as when packaging your application for distribution. In the `app.yml` file you can load UI stacks, libraries, helpers, backscripts, and frontscripts from any location on your computer, even the LiveCode User Extensions folder. When your application is packaged all of the necessary resources are brought together to build the final application.

IMPORTANT: Make sure you use the same number of spaces for each indentation level in the YAML file. The current YAML parser is rather limited and may not load your configuration file correctly if you use two spaces to indent one level but three spaces to indicate indentation in a different level.

```
version: x[.x[.x]]
build: [x]
encrypt stacks: true|false [If true then create an .env file alongside the app.yml file with PASSWORD=YOUR_PASSWORD_HERE in it. Don't commit the .env file to your version control repository.]
multiple instances: true|false
relaunch in background: true|false
application data:
  folder: [relative path to app data folder with user or shared data folders on the computer]
  user: true|false [Set to true to create an application data folder in the current user location on the computer]
  shared: true|false [Set to true to create an application data folder in the shared location on the computer]
creator code: [app creator code registered with Apple]
shutdown when all windows are closed: true|false
components:
  1:
    filename: [relative path to a specific component folder or a stack file within components folder]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for this stack.
  2:
    folder: [path to folder containing components]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for all stacks in the folder.
extensions:
  1:
    filename: [relative path to .lcm extension file]
  2:
    folder: [relative path to folder containing .lcm extensions]
  ...
behaviors:
  1:
    filename: [relative path to stack file within behaviors folder]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for this stack.
  2:
    folder: [relative path a folder with behavior stack files]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for all stacks in the folder.
  ...
libraries:
  1:
    filename: [relative path to stack file within libraries folder]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for this stack.
  2:
    folder: [relative path a folder with library stack files]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for all stacks in the folder.
  ...
frontscripts:
  1:
    filename: [relative path to stack file within frontscripts folder]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for this stack.
  2:
    folder: [relative path a folder with frontscript stack files]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for all stacks in the folder.
  ...
backscripts:
  1:
    filename: [relative path to stack file within backscript folder]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for this stack.
  2:
    folder: [relative path a folder with backscript stack files]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for all stacks in the folder.
  ...
helpers:
  1:
    filename: [relative path to folder containing helper]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for this stack.
  2:
    folder: [relative path a folder with helper folders]
    encrypt: Optional parameter that can override the `encrypt stacks` setting for all stacks in the folder.
  ...
preferences:
  user:
    macos:
      filename: [com.mycompany.myproduct]
    windows:
      filename: [relative path to preference file within user app data folder] e.g. ./MyApp/1.0/MyApp.pref
  shared:
    macos:
      filename: [relative path to preference file within shared app data folder]
    windows:
      filename: [relative path to preference file within shared app data folder]
file extensions:
  [Description]: [Extensions (comma-delimited)]
file extension groups:
  [Group Name]:
    1:
      name: [Category Name]
      extensions: [Extensions (comma-delimited)]
    ...
build folder: ../../myapp-distribution
build profiles:
  default:
    post build script: [relative path to LiveCode file that will be run post build.
    macos:
      certificate name: [name of certificate to sign OS X applications with]
    copy files:
      all:
        1:
          filename: [relative path to file or folder that should be copied to build folder]
          destination: [relative destination folder without build folder]
        ...
      macos:
        ...
      windows:
        ...
      linux:
        ...
    root auto update url: [URL where updates to your application can be found]
  development:
  beta:
  release:
```

# Relaunching Application

In the `app.yml` file you can configure a `multiple instances` property. Set to true if you want your application to support multiple instances. If `multiple instances` is `false` and you don't want the defaultStack to come forward when the user relaunches the application then set `relaunch in background` to true.

When the `relaunch` message is processed by the levure standalone, a `RelaunchApplication` message will be dispatched to the `app` stack. If your application requires any special logic for bringing windows forward then it should be handled here. If any command line parameters are passed to `relaunch` then the `ProcessCommandLineParameters` message will be dispatched to the `app` stack as well.
