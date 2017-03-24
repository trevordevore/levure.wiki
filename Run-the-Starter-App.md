After you have [set up your project folder](Set-Up-Your-Project-Folder), you can run the starter application to load a minimal Levure application and learn the basics.

To run the starter app, run `standalone.livecode` in the `app` folder and click the *Open Application* button. A Sample Window stack will open. Now a minimal application is running using the Levure framework .

**IMPORTANT:** Whenever you work with a Levure application, always start by running the standalone. Starting with the standalone ensures that all the stacks in the Levure framework system are properly activated.

Open your LiveCode Project Browser (Tools > Project Browser) and view the open stacks. The list of open stacks should look something like this:

* app
* Levure Sample Window Card Behavior
* LevureFramework
* LevureSampleWindow
* LevureStandalone

The two Sample Window stacks will be replaced by your stacks when you develop your application, so let's ignore them. The three remaining stacks are the core of the Levure framework:

* app
* LevureFramework
* LevureStandalone

The Levure framework is a system of three Livecode stacks and one YAML text file. Each stack has a file name that you see in your project folder and a stack name that is used when the stack is open in your application.

| File Name | Stack Name |
| -------- | ----------- |
| app.livecodescript | app |
| levure.livecodescript | LevureFramework |
| standalone.livecode | LevureStandalone |
| app.yml |   |

Let's look at each part of the system:

## LevureStandalone

`LevureStandalone` is the stack name of the standalone you run to start your application. The standalone file can be either `standalone.livecode` in development or a standalone executable built from `standalone.livecode`.

The purpose of `LevureStandalone` is to load the `LevureFramework` stack as a behavior. This is why you must always start a Levure application with the standalone. Once `LevureFramework` is loaded it takes over and handles the application startup from there.

* [Learn about LevureStandalone](standalone.livecode)

## LevureFramework

The `LevureFramework` script-only stack has the primary framework functionality. When you start an application with the standalone, `LevureFramework` is opened as a behavior of `LevureStandalone` and is put into the message path as a global library with `start using`. You interact with `LevureFramework` handlers and functions through the [Levure API](Levure-API).

When `LevureFramework` is first loaded it manages the startup of your application by performing a series of actions:

1. Load the contents of the `app.yml` file into an array so its configuration settings are accessible to the framework.

2. Load `app.livecodescript` which has the stack name `app` in memory.

3. Load any externals specified in `app.yml`.

4. Load any helpers specified in `app.yml` whose `preload` property is true. Any helper included with the framework is preloaded.

5. Create application data folders as specified in `app.yml`.

6. Dispatch `PreloadApplication` to the `app` stack.

7. Load remaining application assets as specified in `app.yml`. Extensions, libraries, backscripts, frontscripts are loaded into memory. UI stacks are added to list of stackFiles of the `app` stack.

8. Dispatch `InitializeApplication` to `app` stack.

9. Dispatch `OpenApplication` to `app` stack.

* [Learn about LevureFramework](levure.livecodescript)

## app

The purpose of the `app` script-only stack is to allow you to control the startup and shutdown operations for your application. The `app` stack receives messages from `LevureFramework` during application startup and shutdown. 

During startup, `LevureFramework` sends `app` a series of messages. Each message is sent at a different stage of the startup, enabling you to control the timing of your application initialization operations.

### PreloadApplication

The `PreloadApplication` handler in `app` is where you perform operations that need to happen before your application stacks specified in `app.yml` are loaded.

### InitializeApplication

The `InitializeApplication` handler in `app` is where you perform initialization operations that need to happen before your UI stack is opened. At this point all your application stacks specified in `app.yml`, except for your UI components, are loaded.

### OpenApplication

The `OpenApplication` handler in `app` is where you open your visible UI stack. Startup and initialization is finished.

### PreShutdownApplication

`LevureFramework` sends `app` the `PreShutdownApplication` message before the application shuts down. The `PreShutdownApplication` handler in `app` is where you perform any cleanup operations before shutdown.

* [Learn about the app stack](app.livecodescript)

## app.yml

The `app.yml` file is a YAML text file where you specify all the configuration settings for your application. This file sits alongside the `standalone.livecode` and `app.livecodescript` stack files in [your app folder](Your-App-Folder). To modify this file for your application, you will use the text editor of your choice (we suggest [Sublime Text](Using-Sublime-Text-with-Levure)).

`LevureFramework` reads the settings in `app.yml` into an array when your application first starts up. `LevureFramework` then uses these settings when loading your application as well as when packaging your application for distribution.

In `app.yml` you specify your application UI stacks, libraries, helpers, backscripts, and frontscripts to be loaded. You can also specify any extensions and externals to be used and define settings for building and packaging your application distributions.

* [Learn about app.yml](app.yml)

<br>

__NEXT:__ [Your App Folder](Your-App-Folder)
