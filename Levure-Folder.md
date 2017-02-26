The `levure` folder contains a copy of the Levure master on Github.

* :open_file_folder: your_project_folder
  - :open_file_folder: levure
    - :file_folder: docs
    - :file_folder: framework
    - :file_folder: packager
    - :file_folder: sample_app
    - :file_folder: utils
  - :file_folder: your_application_folder

You should not modify any code in the `levure` folder. If you followed the [suggested setup for your project](https://github.com/spencerlearning/levure/wiki/Set-Up-Your-Project-Folder) then the `levure` folder is a Git submodule that can easily be synced with the Levure master on Github.

To sync the `levure` folder submodule to the latest master, enter the following on your terminal command line (make sure you are in the root of your project folder):

```
git submodule update --remote levure
```

