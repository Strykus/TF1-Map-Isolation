## 1.0.6

- Fixed a crash when the map is loaded on a listen server (for example with the `map` console command): the map now precaches its static prop and entity models.
- Fixed a menu crash (more than 20 UI image atlases) when several TF1 maps are installed: the map preview is no longer loaded in the lobby.
