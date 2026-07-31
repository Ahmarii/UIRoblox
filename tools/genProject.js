const fs = require("fs");
const path = require("path");

const project = {
  name: "UIRoblox",
  emitLegacyScripts: false,
  tree: {
    $className: "DataModel",
    ReplicatedStorage: {
      Packages: { $path: "Packages" },
      Source: {
        $className: "Folder",
        Core: {
          $className: "Folder",
        },
        Features: {
          $className: "Folder",
          App: {
            $className: "Folder",
            UI: {
              $className: "Folder",
              AppRoot: {
                $path: "src/features/app/ui/AppRoot.luau",
              },
              "AppRoot.story": {
                $path: "src/features/app/ui/AppRoot.story.luau",
              },
            },
          },
        },
        Game: {
          $className: "Folder",
        },
        StartUp: {
          $className: "Folder",
          ClientRuntime: {
            $path: "src/startup/ClientRuntime.luau",
          },
        },
      },
    },
    ServerScriptService: {
      Core: { $className: "Folder" },
      Features: { $className: "Folder" },
      Game: { $className: "Folder" },
      StartUp: { $className: "Folder" },
    },
    StarterPlayer: {
      $className: "StarterPlayer",
      StarterPlayerScripts: {
        $className: "StarterPlayerScripts",
        Client: {
          $path: "src/startup/Client.client.luau",
        },
      },
    },
  },
};

fs.writeFileSync(path.join(__dirname, "..", "default.project.json"), JSON.stringify(project, null, 2));
console.log("Generated default.project.json");
