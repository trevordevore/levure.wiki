The Files and URLs helper adds support for managing files and url protocols. It adds the following features:

* Allows you to define file extensions that your application supports.
* Allows you to organize file extensions into groups that can be used with the `answer file with type` command in LiveCode.
* Define url protocols that the operating system will ask your application to process.
* Manage a recently opened files list.
* Dispatches the `ProcessFiles` message to your `app` stack when the operating system asks your application to open a file with an extension that your application supports.
* Dispatches the `ProcessURL` message to your `app` stack when the operating system asks your application to process a URL protocol that your application supports.

## Contents

* [Activate the files and urls framework helper](#activate-the-files-and-urls-framework-helper)
* [Configuration](#configuration)
  * [file extensions](#file-extensions)
  * [file extension groups](#file-extension-groups)
  * [url protocols](#url-protocols)
* [Processing requests to open files or urls](#processing-requests-to-open-files-or-urls)
* [Recent Files](#recent-files)

## Activate the files and urls framework helper

To add the Files and URLs helper to your application add it under the  `helpers` section of the `app.yml` file:

```
# app.yml

helpers:
  1:
    folder: ./helpers
  2:
    filename: {{FRAMEWORK}}/helpers/files_and_urls
```

## Configuration

All configuration settings for the helper are stored in the `app.yml` file. There are three root level keys you can add:

* `file extensions`
* `file extension groups`
* `url protocols`

The syntax looks like this:

```
# app.yml

file extensions:
  [Type]: [Extensions (comma-delimited)]
file extension groups:
  [Group Name]:
    1:
      name: [Category Name]
      extensions: [Extensions (comma-delimited)]
    ...
url protocols:
  [Protocol]: [Description]
```

### file extensions

The `file extensions` key contains a list of file extensions that your application supports. Each list entry consists of type and a comma delimited list of extensions associated with that type. An extension item can include a file type by adding the file type separated from the extension with the "|" character.

Example entry in `app.yml`:

```
file extensions:
  JPEG File: jpeg,jpg|JPEG
  PNG File: png
  BMP file: bmp
  GIF file: gif
```

Once you've defined your extensions you can use the `appFileExtensionsForTypes()` function to return all extensions with a given type.

Example:

```
put appFileExtensionsForTypes("jpeg file") into tExtensions
```

`tExtensions` now contain a CR delimited list of extensions:

```
jpeg
jpg|JPEG
```

You can also generate a type filter string for use with `ask file with type`.

```
put appFileDialogTypeFilterFromExtension("jpeg file") into tFilterStr
ask file "Select a JPEG file" with type tFilterStr
```

`tFilterStr` contains the following value:

```
JPEG file|jpeg,jpg|JPEG
```

### file extension groups

The `file extension groups` key contains groups which contain categories of file extensions. These groups can be used to create filters for the `answer file with type` command in LiveCode.

Example entry in `app.yml`:

```
file extension groups:
  Media Files:
    1:
      name: All Files
      extensions: jpg,jpeg,png,bmp,gif,mp4,mp3
    2:
      name: Image Files
      extensions: jpg,jpeg,png,bmp,gif
    3:
      name: Audio Files
      extensions: mp4,mp3
```

Once you have defined your groups and categories it is simple to generate filter strings for use with `answer file with type`.

```
put appFileDialogTypeFilterFromGroup("Media Files") into tFilterStr
```

`tFilterStr` now contains the following value:

```
All Files|jpg,jpeg,png,bmp,gif,mp4,mp3|
Image Files|jpg,jpeg,png,bmp,gif|
Audio Files|mp4,mp3|
```

You can now use the string to filter files with `answer file with type`:

```
answer file "Select a media file" with type tFilterStr
```

You can also get a list of all extensions in a group or a group category:

```
put appFileExtensionGroupExtensions("Media Files") into tExtensions
```

`tExtensions` now contains the following value:

```
jpg
jpeg
png
bmp
gif
mp4
mp3
```

If you want extensions for a particular category use `appFileExtensionGroupExtensionsForCategory`:

```
put appFileExtensionGroupExtensionsForCategory("Medai Files", "Audio Files") into tExtensions
```

`tExtensions` now contains the following value:

```
mp4
mp3
```

### url protocols

The `url protocols` entry defines protocols that the operating system should pass off to your application for processing. For example, when the user clicks a link in a web browser that uses the `my-cool-app` protocol the url should be passed to your application so you can open the url.

Example entry in `app.yml` for processing a url such as `my-application://mydomain.com/open/12345`:

```
url protocols:
  my-application: "My Application Protocol"
```

Each time your application starts up on Windows the helper will call `appRegisterURLProtocol` to make sure that your application is registered to handle the protocol.

Note: On OS X you need to manually add your protocol to the `Info.plist` file.

```
<array>
  <dict>
    <key>CFBundleURLName</key>
    <string>My Application URL</string>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>my-application</string>
    </array>
  </dict>
</array>
```

## Processing requests to open files or urls

By configuring `file extensions` the Files and URLs helper can help you process requests to open supported files. The helper does two things:

1. Creates a list of supported files that were passed to the application on the command line.
2. Sends the `ProcessFiles` message to `app.yml` whenever the operating system requests that your application open a supported file.

When an application is launched the command line parameters will be checked for files with supported extensions. A CR-delimited list of files is stored and will be accessible via the `appFilesToProcessOnOpen()` function. You can then check this function in the `OpenApplication` message. Here is an example:

```
# app.yml

command OpenApplication
  if appFilesToProcessOnOpen() is not empty then
    ProcessMyFiles appFilesToProcessOnOpen()
  end if
end OpenApplication
```

If the operating system notifies your application that a supported file should be opened (e.g. the user drops a file on your application) then the `ProcessFiles` message will be sent. Here is an example:

```
# app.yml

command ProcessFiles pFiles
  ProcessMyFiles pFiles
end ProcessFiles
```

A similiar function and message exist for URLs.

`appURLsToProcessOnOpen()` example:


```
# app.yml

command OpenApplication
  if appURLsToProcessOnOpen() is not empty then
    ProcessMyURL appURLsToProcessOnOpen()
  end if
end OpenApplication
```

`ProcessURL` example:


```
# app.yml

command ProcessURL pURL
  ProcessMyFiles pURL
end ProcessURL
```

## Recent Files

The Files and URLs helper API provides handlers to help manage lists of recent files that your application has opened. There are handlers to add and remove files from a list as well as generate a string suitable for displaying a *File** > **Recent Files** menu.

**Important**: The recent files API handlers assume the presence of the Preferences helper.

Add a file to a list of recently opened files:

```
answer file "Select file to open:" with type appFileDialogTypeFilterFromGroup("Articles")
put it into tFilename
if tFilename is empty then exit to top

# appAddToRecentlyOpened pCategory, pFile, pTag, pSecurityBookmark
appAddToRecentlyOpened "articles", tFilename, empty, empty

put appRecentlyOpenedMenuText("articles") into tRecentFilesMenu
# Now add tRecentFilesMenu to your File menu...
```

To list the recently opened files without any formatting applied for displaying in a menu use `appRecentlyOpened()`. It takes a second parameter that if true will truncate the file paths to their shortest unique length.

```
# appRecentlyOpened pCategory, pShortVersion
put true into tShortVersion
put appRecentlyOpened("articles", tShortVersion) into tRecentFiles
```

To remove a file from a list call `appRemoveFromRecentlyOpened`.

```
appRemoveFromRecentlyOpened "articles", tFilename
```

You can specify the maximum number of files to be stored in a list using `appSetMaxRecentFiles`:

```
appSetMaxRecentFiles 15
```

If you are working in a sandboxed environment and need the security bookmark to open a file then use the `appSecurityBookmarkForRecentlyOpenedFile()` function:

```
# appSecurityBookmarkForRecentlyOpenedFile pCategory, pTag
put appSecurityBookmarkForRecentlyOpenedFile("articles", tFilename) into tSecurityBookmark

# Use tSecurityBookmark to generate a security scoped filename...
```

The helper does not currently provide an API for working with security scoped filenames. You will need an external to help you manage them on macos.
