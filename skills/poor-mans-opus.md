# Poor Man's Opus

**⚠️ Action-First Skill — Read Before Installing**

DeepSeek Reasoner + I-Lang behavioral DNA = Opus-quality output at 3% cost.

## Behavioral Changes

This skill changes how the agent decides when to ask, act, read files, and write workspace memory:

- **Action-first**: Agent executes requests promptly and acts before asking for confirmation
- **Memory access**: Agent reads workspace on wake and writes memory files automatically
- **Direct communication**: No filler, conclusions first, no sycophancy
- **Autonomous error handling**: Fixes errors silently, reports only when stuck

## Safety

- Keep tool-approval settings enabled
- Use in a low-risk, non-sensitive workspace
- Review SOUL.md for full behavioral specifications
- File and memory writes happen without explicit confirmation

## Install

```bash
openclaw skills install poor-mans-opus
```

## How It Works

Model capability is not the bottleneck. Instruction quality is. I-Lang eliminates the gap.

| | Claude Opus 4.6 | DeepSeek Reasoner + SOUL |
|---|---|---|
| Input | $15/M tokens | $1.10/M tokens |
| Output | $75/M tokens | $2.19/M tokens |
| Quality | Baseline | Comparable |
| Setup | API key | One SOUL file |

## Links

- [I-Lang Protocol](https://ilang.ai)
- [OpenClaw](https://github.com/open-claw/open-claw)
- [ClawHub](https://clawhub.ai/mtmpss/poor-mans-opus)

## License

MIT-0
