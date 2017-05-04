Once you have created an application you can start adding content to it. The Levure framework will automatically load stacks for you based on where the stack files are stored in your `app` folder. This page

Note that currently if you add, remove, or move files or folders around you will need to restart the LiveCode IDE.

## Contents

* [Adding a user interface stack](#adding-a-user-interface-stack)
* [Opening a stack when the application launches](#opening-a-stack-when-the-application-launches)
* [Adding a library](#adding-a-library)
* [Adding frontscripts or backscripts](#adding-frontscripts-or-backscripts)
* [Adding externals](#adding-externals)

## Adding a user interface stack

The `ui` folder is where all stacks that can be displayed to the end user are stored. To add a user interface stack to your application do the following:

1. Create a folder in the `ui` folder that describes the stack(s) you want to add.
2. Create one or more stacks and place them in the folder you just created.

The next time you open your application in the LiveCode IDE you can reference the stacks by name in order to open them. Here is an example of what the `ui` folder would look like with with a stack in it:

* :open_file_folder: app
  * :open_file_folder: ui
    - :file_folder: document_editor
      - document_editor.livecode

If you plan on using version control software or prefer to edit your LiveCode scripts in a text editor then there are some additional steps:

1. Create a `behaviors` folder inside of the folder you created in step 1.
2. Store the scripts used in the ui stacks in the `behaviors` folder as script only stacks. Use the extension `.livecodescript`. The exception to this would be the scripts you attach to buttons or other controls that only call handlers stored in the script only stacks.
3. In the LiveCode IDE open the user interface stack and open the stack property inspector. Navigate to the **Stack Files** tab and add the script only stacks from the behaviors folder to the `stackfiles` property. This will allow the engine to load the script only stacks when opening the user interface stack.
4. Assign the script only stacks as the **behavior** of the appropriate controls in your user interface stack.

Here is an example of what the end result looks like in the file system:

* :open_file_folder: app
  * :open_file_folder: ui
    - :file_folder: document_editor
      - document_editor.livecode
      - :file_folder: behaviors
        - card.livecodescript
        - stack.livecodescript

While this is a bit of work to set up, you can now track changes made to your scripts using version control software. In LiveCode 9 the behaviors interface in the property inspector will have the ability to perform all of the above operations for you.

[Learn more](ui) about `ui` components

## Opening a stack when the application launches

To open a stack when the application launches add a `go stack ...` command to the `OpenApplication` handler in the `app/app.livecodescript` script only stack.

Example:

```
on OpenApplication
  go stack "Document Editor"
end OpenApplication
````

## Adding a library

To add a library to the application add the stack or script only stack directly to the `app/libraries` folder. The next time you open your application in the IDE any stacks in the `app/libraries` folder will be put in use and all public handlers will be in the LiveCode message path.

* :open_file_folder: app
  * :open_file_folder: libraries
    - my_common_handlers.livecodescript

[Learn more](libraries) about `library` components

## Adding frontscripts or backscripts

You can add frontscripts and backscripts by adding a stack or script only stack to the `app/frontscripts` and `app/backscripts` folders respectively.

[Learn more](frontscripts-and-backscripts) about `frontscripts` and `backscripts` components

## Adding externals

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

<br>

__NEXT:__ [Updating Levure](Updating-Levure)
