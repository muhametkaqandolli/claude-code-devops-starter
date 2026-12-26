# Claude Code for DevOps: a starter skill and hook

The two files from my video "Claude Code for DevOps engineers: skill, hook or MCP?" on [@muhamettech](https://www.youtube.com/@muhamettech).

- **The skill** ([`skills/incident/SKILL.md`](skills/incident/SKILL.md)) is the playbook: the steps Claude follows when a service is down.
- **The hook** ([`hooks/guard-production.sh`](hooks/guard-production.sh)) is the guard: it checks every Bash command before it runs, and blocks deletes in production.

## Install the hook

You need `bash` and [`jq`](https://jqlang.org). **Without `jq` the hook blocks nothing**, so run the test in step 3.

1. Copy the script:

   ```sh
   mkdir -p ~/.claude/hooks
   cp hooks/guard-production.sh ~/.claude/hooks/
   ```

2. Add the `hooks` part of [`settings.json`](settings.json) to your own `~/.claude/settings.json`. Don't replace the whole file if you already have one.

3. Test the copy you installed. It only checks the hook's answers and deletes nothing:

   ```sh
   bash test-hook.sh ~/.claude/hooks/guard-production.sh
   ```

   Every line should start with `ok`.

4. Start a new Claude Code session and type `/hooks` to see that it is there.

## Install the skill

Copy it into your project:

```sh
mkdir -p your-project/.claude/skills
cp -r skills/incident your-project/.claude/skills/
```

Then type `/incident checkout` in Claude Code, with your service's name. Claude won't start it by itself. The steps are mine, so change them to match how your team works.

## What the hook can't do

It reads the text of a command, nothing more:

- A delete hidden inside a script gets through (`bash cleanup.sh`).
- So does a delete that never says "production", for example when your current kubectl context already points there.
- It only sees the Bash tool, not the PowerShell tool or MCP tools.
- It can also block a harmless command that contains both words.

Change the words in the script to match your own names, and give Claude read-only credentials for production too. The hook is one guard, not the only one.

## License

[MIT](LICENSE)
