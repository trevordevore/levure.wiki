Once you have [created an application project](Creating-an-Application) with the Levure project creator you can start building your application in [your app folder](Your-App-Folder).

The Levure framework automatically loads stacks for you based on where the stack files are stored in your `app` folder and the settings in `app.yml`. Note that whenever you add, remove, or move files or folders around you will need to restart the LiveCode IDE and reload your application with `standalone.livecode` for the changes to take effect.

## Steps in building your application

* [Set application data folder in app.yml](#set-application-data-folder-in-appyml)
* [Set preferences filename in app.yml](#set-preferences-filename-in-appyml)
* [Add a user interface stack](#add-a-user-interface-stack)
* [Open a user interface stack when application launches](#open-a-user-interface-stack-when-application-launches)
* [Customize app.livecodescript](#customize-applivecodescript)
>
* [Add libraries, behaviors, frontscripts and backscripts](#add-libraries-behaviors-frontscripts-and-backscripts)
* [Add helpers](#add-helpers)
* [Add externals](#add-externals)
* [Add extensions](#add-extensions)
* [Add other assets](#add-other-assets)

## Set application data folder in app.yml

A common first step in building your application is to set the `application data folder` value in the `app.yml` file. This is required if you are using preferences in your application.

* [Learn about setting the application data folder](application-data-folder)

## Set preferences filename in app.yml

After setting the `application data folder` you can set the `preferences filename` value in `app.yml`. If you leave this value blank your application will not support preferences.

* [Learn about setting the preferences filename](Helper-preferences#set-the-preferences-file-name)

## Add a user interface stack

User interface (UI) stacks are visible binary LiveCode stacks that your user interacts with when running your application. Each UI stack and its associated behaviors is stored in its own folder within the `ui` folder in your `app` folder.

When you first create your application project with the Levure project creator, a sample UI stack is provided in the `sample_window` folder in the `app/ui` folder. Typically you will delete the `sample_window` folder and add your own UI stack folder(s) into the `ui` folder.

* [Learn about adding a user interface stack](ui)

## Open a user interface stack when application launches

To open a user interface (ui) stack when the application launches add a `go stack ...` command to the `OpenApplication` handler in the `app/app.livecodescript` script only stack.

Example:

```
script "app"
# This is the app.livecodescript script
...
on OpenApplication
  go stack "Document Editor"
end OpenApplication
...
````

## Customize app.livecodescript

TODO

## Add libraries, behaviors, frontscripts and backscripts

### Adding a library

To add a library to the application add the stack or script only stack directly to the `app/libraries` folder. The next time you open your application in the IDE any stacks in the `app/libraries` folder will be put in use and all public handlers will be in the LiveCode message path.

* :open_file_folder: app
  * :open_file_folder: libraries
    - my_common_handlers.livecodescript

[Learn more](libraries) about `library` components

### Adding frontscripts or backscripts

You can add frontscripts and backscripts by adding a stack or script only stack to the `app/frontscripts` and `app/backscripts` folders respectively.

[Learn more](frontscripts-and-backscripts) about `frontscripts` and `backscripts` components

## Add helpers

TODO

## Add externals

Externals are often part of the LiveCode IDE and added to your standalones using the standalone builder settings. If your application uses custom externals that you would like to handle independetly of the IDE then you can load them by creating a **helper**.

1. In the `app/helpers` folder create a folder named `externals`.
2. Place all of the externals required by your application in the `externals` folder.
3. Create a `helper.yml` file in the `externals` folder.
4. Configure the `helper.yml` file to load the externals.

Your folder structure should look something like this:

* :open_file_folder: app
  * :open_file_folder: helpers
    - :open_file_folder: externals
      - helper.yml
      - my_external.bundle
      - my_external.dll
      - my_external.so

The `helper.yml` file should look something like the example below. Note that the `name` property is the value from the external that appears in the `externalPackages` property when the external is loaded.

```
externals:
  macos:
    - filename: my_external.bundle
      name: my_external
  windows:
    - filename: my_external.dll
      name: my_external
  linux:
    - filename: my_external.so
      name: my_external
```

[Learn more](helpers) about `helpers` components

## Add extensions

TODO

## Add other assets

TODO

<br>

__NEXT:__ [Packaging Your Application](packager)
