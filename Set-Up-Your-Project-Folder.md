You can set up a new project using the Levure Setup Assistant, with or without Git.

1. Create a new folder for your project.

2. In the LiveCode development environment, enter this command in the Message Box:

   ```
   go stack url "https://raw.githubusercontent.com/trevordevore/levure/master/utils/create-levure-application.livecode"
   ```

   The Levure Setup Assistant will download and open in LiveCode on your computer.

3. In the setup assistant, if you are managing your project with Git then check the _Use Git_ checkbox. If you are not using Git then leave the _Use Git_ box unchecked.

4. Click the _Create Levure Application_ button and select the folder you created in step 1.

The setup assistant will create three folders in your project folder: `app`, `builds`, and ` levure`. Your project folder now looks like this:

* :open_file_folder: your_project_folder
  - :file_folder: app
  - :file_folder: builds
  - :file_folder: levure

### Your app folder

Your `app` folder is where you develop your application. The setup assistant provides you with an application skeleton to use as a starting point.

To try it out, in a new instance of LiveCode open the `standalone.livecode` stack in the `app` folder and click the button in the stack to load the sample window.

Learn more about your `app` folder here:

* [Your App Folder](Your-App-Folder)

### The builds folder

The `builds` folder is where Levure puts your application distribution builds. Learn more about your `builds` folder here:

* [Builds Folder](Builds-Folder)

### The levure folder

The `levure` folder holds the Levure framework and utilities. Learn more about the `levure` folder here:

* [Levure Folder](Levure-Folder)

## If you checked the Use Git checkbox

If you checked the _Use Git_ checkbox then the setup assistant automatically performed some additional actions:

1. A new Git repository was created in your project folder.

2. The `levure` folder was added as a Git submodule for easy updating.

3. A `.gitignore` file was added to the project folder.

Next: [Updating Levure](Updating-Levure)
