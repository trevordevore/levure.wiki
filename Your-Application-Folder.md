Your application folder is where most of your work takes place when developing a Levure framework application. This folder is where your application-specific stacks, scripts, and resources are stored.

You can use the `sample_app` folder in the Levure project folder as a starting template for your application folder. Just copy and rename the `sample_app `folder to your application name.

Your application folder structure will look similar to this:

* :open_file_folder: your_project_folder
  - :file_folder: levure
  - :open_file_folder: your_application_folder
    - [standalone.livecode](standalone.livecode)
    - [app.yml](app.yml)
    - [app.livecodescript](app.livecodescript)
    - :file_folder: [ui](ui)
    - :file_folder: [libraries](libraries)
    - :file_folder: [behaviors](behaviors)
    - :file_folder: [helpers](helpers)
    - :file_folder: [frontscripts](frontscripts-and-backscripts)
    - :file_folder: [backscripts](frontscripts-and-backscripts)
    - :file_folder: [extensions](extensions)
