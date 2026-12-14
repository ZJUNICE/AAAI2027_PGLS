# PGLS checkpoint for AntMaze Giant Navigate

This checkpoint contains both agents for the adjacent 2x4 partition, seed 0, after 1,000,000 updates. The archived success rate was 65.2%.

From the repository root on Linux, run

```sh
sh checkpoints/giant-navigate-2x4-seed0/restore.sh
```

The script joins the two parts for each agent and verifies both files against SHA256SUMS. It leaves existing files untouched. Keep both agent directories together. The resulting params_1000000.pkl files contain Flax state dictionaries. Only load pickle files from a trusted source.
