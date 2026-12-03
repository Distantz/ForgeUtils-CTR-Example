# ForgeUtils Custom Tracked Ride Example
This repository is a template for a ForgeUtils Custom Tracked Ride (CTR) mod. This repository should be located within the `GAME_NAME\Win64\ovldata\` folder.

## Features
- Working minimal example of a ForgeUtils Custom Tracked Ride.
- Usage of ForgeUtils builders and APIs.
- Full documentation of relevant files.

## First Setup
### Cobra Tools setup
This repository is set up to work with the "flatten lua subfolders" setting in Cobra Tools. Please turn it on if it isn't. If you do not want to use this setting, simply add `database.` to the start of the luadatabase file, and move it directly under the Main folder.

### Packaging
In the OVL tool `ovl_tool_gui.py`, navigate in the top bar to `File > New`. Then select the Main folder within this folder. You will note any lua or file errors in the console. Then, navigate to `File > Save`, this will save the OVL, and you should see the toplevel directory contains three files:
- Main (folder)
- Main.ovl
- Manifest.xml

## VSCode build setup
This repository automatically includes my own developed and battle-tested build scripts which automatically build, launch or package the mod for release!

Note, massive credit to Inaki from the Cobra Tools team for contributing the code for packaging `*.PPUIPKG` files.

There are just a few things to do:
- Set an Environment Variable in your Operating System called `COBRATOOLS` to be the path to your installation of Cobra Tools. This is mine for example: `D:\Git\cobra-tools`. 
- Make sure you have an `.ovlpaths` file in this directory. It should contain a list of relative folders which will be packed into OVLs.
- If doing UI, also include a `.uipackages` file in your main directory. This should contain a list of relative folders which will be converted into `.ppuipkg` files when their parent OVL is built.

If you have done this, you should now be able to navigate to the Run and Debug menu in VSCode and select one of the three options at the top next to the green arrow:
- Run Build (builds the entire mod).
- Run Build and Launch (builds the mod and starts up Planet Coaster 2).
- Package Build (packages the existing build artifacts [ovls, aux files, etc] into a .zip for easy distribution).

# Important Note
Before you send people this file, make sure you follow the instructions on the ACSE Mod Template (https://github.com/Distantz/ACSE-Mod-Template#):
- Rename the mod so it's not called Mod_CTRExample.
- Change the UUID so it is different.