# Landmarks - Scaffolding & TMA example app
>**Note**: The SPM has been renamed from Zen to Scaffolding

## Project info

- The showcase app is built around TMA - The Modular Architecture. App is separated into modules and features as seen in dependency graph below. For more information, visit the [official Tuist documentation](https://docs.tuist.dev/en/guides/features/projects/tma-architecture).
- The app also uses **[Papyrus](https://github.com/joshuawright11/papyrus)** for API communication. It's also the only dependency for the API module in this project.
- The app follows the **MVVM + Coordinator** pattern using the **[Scaffolding](https://github.com/dotaeva/scaffolding)** library.

![Dependency Graph](graph.png "DependencyGraph")

## Setup

The project uses **[Tuist](https://tuist.dev/)** as a project generation tool.

To set up the project, first install Tuist by following the [official guide](https://docs.tuist.dev/en/guides/quick-start/install-tuist), then open up Terminal, move into the project folder and follow these steps:

```
tuist install
tuist generate
```
