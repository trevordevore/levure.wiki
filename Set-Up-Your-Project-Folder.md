Here is a quick way to set up a new Levure-based project. You will need to have Git installed on your computer for these instructions to work.

1. Create a folder for your project.

2. Open your command line terminal and change directories into your project folder.

   ```
   cd <your project folder>
   ```

3. From the command line, create a Git repository in your project folder.

   ```
   git init
   ```

4. Add the Levure repository on Github to your project folder as a Git submodule. This will create a `levure` folder in your project folder. Adding the framework as a submodule allows you to easily keep it synced with the Levure master on Github.

   ```
   git submodule add https://github.com/trevordevore/levure.git levure
   ```

5. Copy the sample_app folder from the `levure` folder into the root of your project folder and rename it to your application name.

   ```
   cp -r levure/sample_app <your_application_folder_name>
   ```

   At this point your project folder should have this folder structure:

   * :open_file_folder: your_project_folder
     - :file_folder: levure
     - :file_folder: your_application_folder

6. Add the contents of your project folder to the Git staging area.

   ```
   git add .
   ```

7. Make your initial commit.

   ```
   git commit -m "Initial commit"
   ```

8. Change `stackScripts` property of `standalone.livecode` in your application folder.

   [BETTER YET: Add `levure/framework/levure.livecodescript` to `stackScripts` of `levure/sample_app/standalone.livecodescript`]

[NOTE: Need to make sure the packager and utils paths work for this application folder position.]

Next: [Your Application Folder](https://github.com/spencerlearning/levure/wiki/Your-Application-Folder)
