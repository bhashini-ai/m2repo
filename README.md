# Bhashini Maven repository

Maven reads release files from the `repository` branch at
`https://raw.githubusercontent.com/bhashini-ai/m2repo/repository`.
Preserve released artifacts and their checksums. Publish changed code under a new version.

## TTS_Utils

TTS API and DeepDub depend on `ai.bhashini.tts:TTS_Utils:1.0`. The JAR matches
the release on both Jenkins agents. Its unpacked contents match a Java 21 build
of [TTS_Utils at 3ea5a49](https://github.com/bhashini-ai/TTS_Utils/tree/3ea5a49).
See the [release instructions](https://github.com/bhashini-ai/TTS_Utils#build-and-release)
for future versions.

From this checkout, run the appropriate check with Bash, Maven, a JDK and
`sha256sum`. Both use an empty temporary Maven cache, require access to Maven
Central for plugins and dependencies, and leave the agent's cache alone.

```bash
bash verify-tts-utils.sh              # Before publishing: test this checkout
bash verify-tts-utils.sh --published  # After publishing: test GitHub
```

Expect both the JAR and POM to report `OK`. A local pass does not prove that
the branch has been pushed. The check verifies the Maven source, requires
strict repository checksums and compares SHA-256 against the known 1.0 files.

## References:
* [How to create a maven repository for your github project step by step](https://gist.github.com/fernandezpablo85/03cf8b0cd2e7d8527063)
* [Raw.githubusercontent.com always giving 404](https://github.community/t/raw-githubusercontent-com-always-giving-404/136369)
