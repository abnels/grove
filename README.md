# Grove

Sovereign file storage for your Urbit ship. Upload, tag, and browse files on your own ship; publish a curated "canopy" of files for friends to subscribe to; subscribe to other ships' canopies.


## Repository layout

```
grove/         # Urbit desk — agents, marks, libs, docket, bill
grove-ui/      # Vite React app that builds into the desk's glob
```


## Distribution

Grove is published from the Urbit ship `~palrum-roclur`

```
|install ~palrum-roclur %grove
```

## Runtime compatibility

This desk targets **Zuse `%408`**. See [the compatibility notes](docs/zuse-408.md)
for the changes, verification, and local installation procedure.

Run the Hoon compatibility regression tests from a `%408` ship's Dojo:

```hoon
-test /=grove=/tests/compatibility/zuse-408
```

Run the UI tests from `grove-ui/` with `npm ci` followed by `npm test`.



## License

MIT
