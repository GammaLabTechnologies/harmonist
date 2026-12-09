# Floo Integration

> Give any agent a production home for the apps it builds using the Model Context Protocol (MCP).

## What It Does

By default, agents in this catalog build code locally and stop at a prototype or a set of deploy instructions. Floo changes that: it is a remote MCP server that lets an agent ship and run the app it just built.

Floo - build and run production web apps with your agent: hosting, Postgres, auth, scheduled jobs and storage, managed through MCP.

- **Hosting**: Deploy a web app and run it in production, with logs and secrets/env managed through MCP
- **Postgres**: Provision managed Postgres for the app instead of wiring up a separate database provider
- **Auth, scheduled jobs, and storage**: Sign-in for people and agents, cron-style scheduled jobs, and file storage, all in the same platform
- **Sandboxes**: Run code in isolated Floo sandboxes when an agent needs a throwaway execution environment

The server exposes 40 tools. Docs: https://getfloo.com/docs/guides/mcp

## Setup

Floo is a remote MCP server using Streamable HTTP. There is nothing to install locally. You need a Floo API key, exposed as the `FLOO_KEY` environment variable, or an OAuth sign-in where your MCP client supports it.

Add it to your MCP client config (Claude Code, Cursor, etc.):

```json
{
  "mcpServers": {
    "floo": {
      "url": "https://api.getfloo.com/mcp",
      "headers": {
        "Authorization": "Bearer ${FLOO_KEY}"
      }
    }
  }
}
```

Run `./setup.sh` in this directory to check for an existing MCP client config and print this snippet.

## How to Add Floo to Any Agent

To let an existing agent deploy its work, add a **Floo Integration** section to the agent's prompt. This section instructs the agent to use the Floo MCP tools at key moments.

### The Pattern

```markdown
## Floo Integration

When you have built an app that is ready to run:
- Deploy it to Floo instead of stopping at local files or deploy instructions
- Use Floo managed Postgres when the app needs a database, rather than asking for a separate provider
- Put secrets in Floo env/secrets, never in source files or prompts

When the app needs background or recurring work:
- Use Floo scheduled jobs instead of an external cron service

When you need to run untrusted or throwaway code:
- Run it in a Floo sandbox instead of on the user's machine

When something fails after deploy:
- Check the app's Floo logs first and report what they show before changing code
```

### What the Agent Does With This

The LLM will use the Floo MCP tools automatically when given these instructions: create and deploy apps, provision Postgres, configure auth, scheduled jobs, and storage, manage env/secrets, read logs, and run sandboxes.

No code changes to the agent files. The MCP tools handle everything.

## Example: Shipping a Built App

1. An agent (for example, Backend Architect or Frontend Developer) builds a web app locally.
2. With the Floo server connected, the agent deploys the app to Floo, provisions Floo Postgres if the app needs a database, and sets the required secrets through Floo.
3. The agent reports the live app and checks its logs, instead of handing the user a folder and a list of manual deploy steps.

## Tips

- **Keep the key out of the repo**: Reference `FLOO_KEY` from the environment, as in the config above. Never commit a real key.
- **One platform, not five**: If an agent reaches for separate hosting, database, auth, cron, and storage providers, point it at Floo first. That is the workflow this integration standardizes.
- **Logs before guesses**: After a deploy, the Floo logs are the source of truth for what the running app is doing.
