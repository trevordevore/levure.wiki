To include additional files and folders in your application builds, for example database and media files, use the `copy files` section in `app.yml`:

```
# app.yml

    copy files:
      all platforms:
      macos:
      windows:
      linux:
      ios:
      android:
```

IMPORTANT: Do not use the "Copy Files" pane in the LiveCode Standalone Application Settings, because it may not copy nested folders and subfolders properly. Always use the `copy files` section in `app.yml` to include additional files and folders in your builds.

## Examples

* [Include files in the root of app folder](#include-files-in-the-root-of-app-folder)
* [Include files in nested folders in app folder](#include-files-in-nested-folders-in-app-folder)
* [Include folders in the root of app folder](#include-folders-in-the-root-of-app-folder)
* [Include specific subfolders in nested folders in app folder](#include-specific-subfolders-in-nested-folders-in-app-folder)

## Include files in the root of app folder

To copy specific files in the root of the `app` folder into the same relative location in the distribution build...

- :open_file_folder: app
  - app.yml
  - app.livecodescript
  - standalone.livecode
  - file_to_copy_1.ext
  - file_to_copy_2.ext

...put this in the `copy files` section in `app.yml`:

```
copy files:
  all platforms:
    1:
      filename: ./file_to_copy_1.ext
    2:
      filename: ./file_to_copy_2.ext
  macos:
  windows:
  linux:
  ios:
  android:
```

To copy specific files only on iOS and Android, do this:

```
copy files:
  all platforms:
  macos:
  windows:
  linux:
  ios:
    1:
      filename: ./file_to_copy_1.ext
  android:
    1:
      filename: ./file_to_copy_2.ext
```

## Include files in nested folders in app folder

To copy specific files in nested folders in the `app` folder into the same relative locations in the distribution build...

- :open_file_folder: app
  - app.yml
  - app.livecodescript
  - standalone.livecode
  - :open_file_folder: nested_folder_1
    - file_to_copy_1.ext
  - :open_file_folder: nested_folder_2
    - :open_file_folder: sub_folder
      - file_to_copy_2.ext

...put this in the `copy files` section in `app.yml`:

```
copy files:
  all platforms:
    1:
      filename: ./nested_folder_1/file_to_copy_1.ext
      destination: ./nested_folder_1
    2:
      filename: ./nested_folder_2/sub_folder/file_to_copy_2.ext
      destination: ./nested_folder_2/sub_folder
  macos:
  windows:
  linux:
  ios:
  android:
```

## Include folders in the root of app folder

To copy specific folders in the root of the app folder with all of their contents, including subfolders, into the same relative location in the distribution build...

- :open\_file\_folder: app
  - app.yml
  - app.livecodescript
  - standalone.livecode
  - :file_folder: folder_to_copy_1
  - :file_folder: folder_to_copy_2

...put this in the `copy files` section in `app.yml`:

```
copy files:
  all platforms:
    1:
      filename: ./folder_to_copy_1
    2:
      filename: ./folder_to_copy_2
  macos:
  windows:
  linux:
  ios:
  android:
```

## Include specific subfolders in nested folders in app folder

To copy specific subfolders in nested folders in the `app` folder into the same relative locations in the distribution build...

- :open_file_folder: app
  - app.yml
  - app.livecodescript
  - standalone.livecode
  - :open_file_folder: nested_folder
    - :file_folder: sub_folder_to_copy_1
    - :file_folder: sub_folder_to_copy_2
    - :file_folder: sub_folder_to_exclude

...put this in the `copy files` section in `app.yml`:

```
copy files:
  all platforms:
    1:
      filename: ./nested_folder/sub_folder_to_copy_1
      destination: ./nested_folder
    2:
      filename: ./nested_folder/sub_folder_to_copy_2
      destination: ./nested_folder
  macos:
  windows:
  linux:
  ios:
  android:
```

NOTE: The above settings will only copy `sub_folder_to_copy_1` and `sub_folder_to_copy_2` into the distribution build. The subfolder `sub_folder_to_exclude` will not be copied.
