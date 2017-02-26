The `frontscripts` and `backscripts` folders sit alongside the `app.yml` file in [your application folder](https://github.com/spencerlearning/levure/wiki/Your-Application-Folder). They hold script-only stack files that will be opened on application startup.

* Scripts in `frontscripts` are loaded using `insert script of <stack> into front`.
* Scripts in `backscripts` are loaded using `insert script of <stack> into back`.

Frontscripts and backscripts can be loaded individually or in bulk. You specify which frontscripts and backscripts to load in `app.yml`. If you specify a folder then every file in that folder and any subfolders should be a script-only LiveCode stack. The folder will load recursively so any subfolders will be loaded as well.

## Update frontscript and backscript sections in app.yml

Whenever you add frontscripts or backscripts be sure to update the corresponding sections of `app.yml`. This enables the framework to properly load your frontscripts and backscripts at startup.

```
# app.yml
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
...
```
