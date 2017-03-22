The framework includes a number of helpers in the `levure/framework/helpers` folder that you can use in your application.  You should not modify the framework helpers. They will be updated to the latest versions whenever you [update Levure](Updating-Levure) in your project folder.

* :open_file_folder: your_project_folder
  - :file_folder: app
  - :file_folder: builds
  - :open_file_folder: levure
    - :open_file_folder: framework
      - levure.livecodescript
      - :open_file_folder: helpers
        - :file_folder: [broadcaster](#broadcaster)
        - :file_folder: [files_and_urls](#files_and_urls)
        - :file_folder: [logger](#logger)
        - :file_folder: [preferences](#preferences)
        - :file_folder: [translate](#translate)
        - :file_folder: [undo_manager](#undo_manager)
        - :file_folder: [window_manager](#window_manager)

## How to load a framework helper

To load a framework helper use the {{FRAMEWORK}} variable in `app.yml`.

For example, this entry in `app.yml` will load the `preferences` framework helper:

```
helpers:
  1:
    filename: {{FRAMEWORK}}/helpers/preferences
```

Any helper included with the framework automatically has its `preload` flag set to true. That means the helper will be loaded before the `PreloadApplication` message is sent to the `app` stack` (application.livecodescript`).

## broadcaster

The `levure/framework/helpers/broadcaster` helper provides an API for broadcasting and listening for messages.

## files_and_urls

The `levure/framework/helpers/files_and_urls` helper helps with files associated with your application, managing a recent files list, as well as when the OS asks your application to process a url. Also includes functions for generating file dialog type filter strings.

`ProcessFiles` message sent to `app` stack. Check `appGetFilesToProcessOnOpen` when app opens for files passed on command line.

`ProcessURL` message sent to `app` stack. Check `appGetURLsToProcessOnOpen()` when app opens for urls passed on the command line.

## logger

The `levure/framework/helpers/logger` helper provides an API for setting up a log file. Has option to log internet traffic. Turning it on will intercept the ulLogit message that libURL uses and log those messages to your log file.

## preferences

The `levure/framework/helpers/preferences` helper provides an API for managing your application preferences. On OS X and external is used so that you can set preferences using the OS X APIs. On Windows and Linux preferences are stored in a file containing data serialized using arrayEncode.

## translate

The `levure/framework/helpers/translate` helper provides an API for providing translated versions of strings in your app. When you call translateSetLocale the library looks for a `./locales/[LANG_CODE].yml` file alongside your `app.yml` file.

## undo_manager

The `levure/framework/helpers/undo_manager` helper manages undo in your application.

## window_manager

The `levure/framework/helpers/window_manager` helper manages windows in your application. Set a flag on a stack and it's position will be stored across sessions. Also keeps stacks on screen when the desktopChanged message is received.
