The `levure/framework` folder contains the `levure.livecodescript` script-only LiveCode stack which has the Levure library handlers and provides the primary framework functionality. The folder also contains a `helpers` folder which adds additional framework functionality. You should not modify any code in the `levure/framework/levure.livecodescript` stack or in the `levure/framework/helpers` folder.

* :open_file_folder: your_project_folder
  - :open_file_folder: app
    - standalone.livecode
  - :file_folder: builds
  - :open_file_folder: levure
    - :open_file_folder: framework
      - levure.livecodescript
      - :file_folder: helpers
    - :file_folder: packager
    - :file_folder: utils

When your application starts up, the `levure.livecodescript` stack script is automatically opened and attached to your executable standalone stack as a behavior. The framework script is then placed into the message path with `start using` so the framework handlers are globally accessible throughout your application.

## levureFramework.livecodescript

The framework logic is located in the `levure.livecodescript` file. The stack must be assigned as the behavior of another stack which is assumed to be the `standalone.livecode` stack. The `levureInitializeAndRunApplication` will initialize and load the framework. Here is what happens during loading:

1. If an sAppA script local exists and the stack is running in the development environment then use values from that. It means the app has been packaged. Otherwise load the `app.yml` file, searching first alongside the `standalone.livecode` stack file and then directly within any folders that are alongside the `standalone.livecode` stack. If `app.yml` is not found then app cannot be loaded.
2. Process any command line arguments using the `app_files_and_urls` helper (if `app.yml` explicitly loads this helper).
3. Load `app.livecodescript` from folder containing the `app.yml` file.
4. Load externals.
5. Load helpers whose "preload" property is true. Any helper that ships with the framework is preloaded. When a helper is loaded all extensions, libraries, backscripts, and frontscripts that make up a helper will be loaded. UI stacks are added to list of stackFiles of the `app` stack.
6. Create application data folders.
7. Dispatch `PreloadApplication` to the `app` stack.
8. Load remaining application assets. Extensions, libraries, backscripts, frontscripts are loaded into memory. UI stacks are added to list of stackFiles of the `app` stack.
9. Dispatch `InitializeApplication` to `app` stack.
10. Dispatch `OpenApplication` to `app` stack.

## Framework helpers

The `levure/framework` folder also contains a `helpers` folder which adds additional functionality to the framework. The helpers in the `levure/framework/helpers` folder should normally not be modified.

* [Learn more about framework helpers](framework-helpers)
