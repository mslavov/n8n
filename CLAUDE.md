# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This repository is dedicated to creating n8n workflows using Claude Code. It contains two comprehensive workflow collections as git submodules:
- `awesome-n8n-templates/`: Curated collection of quality n8n workflow examples organized by use case
- `n8n-workflows/`: Large-scale repository with 2,055+ workflows and advanced search capabilities

## n8n Workflow Development Commands

### n8n Cloud Instance Configuration
- **Instance URL**: https://mslavov.app.n8n.cloud/
- **API Configuration**: Set in `.mcp.json` using environment variable `${N8N_API_KEY}`
- **Security**: Never commit API keys. Always use environment variables.

### Running n8n MCP Server
```bash
# Set API key environment variable
export N8N_API_KEY="your-actual-api-key"

# Run Claude Code with MCP enabled
claude code
```

## n8n Workflow Structure and Best Practices

### Standard Workflow JSON Format
```json
{
  "name": "Descriptive Workflow Name",
  "nodes": [
    {
      "id": "unique-node-id",
      "name": "Node Display Name",
      "type": "n8n-nodes-base.nodeType",
      "position": [x, y],
      "parameters": {},
      "typeVersion": 1
    }
  ],
  "connections": {
    "Node Name": {
      "main": [[{"node": "Next Node", "type": "main", "index": 0}]]
    }
  },
  "active": false,
  "settings": {}
}
```

### Key Development Principles

1. **Data Structure**: n8n expects data as an array of objects with `json` key:
   ```json
   [{"json": {"key": "value"}}]
   ```

2. **Node Naming**: Use descriptive names like `FetchCustomerData` instead of `Node1`

3. **Modular Design**: Break complex workflows into smaller, reusable sub-workflows

4. **Error Handling**: Include conditional logic and fallback mechanisms

5. **Performance**: Use wait nodes and batch processing for API rate limits

## Workflow Template Resources

### Finding Examples
- **By Use Case**: Search in `@awesome-n8n-templates/[Category]/`
- **By Integration**: Use `@n8n-workflows/workflows/` with pattern matching
- **Common Patterns**:
  - AI/LLM workflows: `@awesome-n8n-templates/OpenAI_and_LLMs/`
  - Email automation: `@awesome-n8n-templates/Gmail_and_Email_Automation/`
  - Social media: `@awesome-n8n-templates/Instagram_Twitter_Social_Media/`

### Workflow Categories in n8n-workflows
1. Communication & Messaging (321 workflows)
2. Web Scraping & Data Extraction (264 workflows)
3. Marketing & Advertising Automation (143 workflows)
4. Data Processing & Analysis (125 workflows)
5. Business Process Automation (77 workflows)

## Common Node Types and Patterns

### Essential Nodes
- `n8n-nodes-base.httpRequest`: API integrations
- `@n8n/n8n-nodes-langchain.lmChatOpenAi`: OpenAI integration
- `n8n-nodes-base.set`: Data manipulation
- `n8n-nodes-base.manualTrigger`: Manual execution
- `n8n-nodes-base.webhook`: External triggers

### Integration Patterns
1. **Webhook → Process → Response**: External API integrations
2. **Schedule → Fetch → Transform → Store**: Data pipeline
3. **Trigger → AI Analysis → Action**: Intelligent automation
4. **Form → Validate → Process → Notify**: User input handling

## Security Considerations

1. **Credentials**: Use n8n's credential system, never hardcode
2. **API Keys**: Store in environment variables or n8n credentials
3. **Sensitive Data**: Remove from exported workflows before sharing
4. **HTTP Headers**: Sanitize authentication headers in shared workflows

## Testing and Validation

1. **Manual Testing**: Use manual trigger nodes for testing
2. **Data Inspection**: Check Table/JSON/Schema views in nodes
3. **Performance Monitoring**: Review execution times in node output
4. **Error Handling**: Test failure scenarios and edge cases

## Workflow Export/Import

- Workflows are saved as JSON files
- Exported files include credential names (but not values)
- Import workflows via n8n UI or API
- Always review and update credentials after import

## Workflow Development with Claude Code

### Saving Workflows
- **Always save new workflows to the `workflows/` folder**
- Use descriptive filenames like `slack-linkedin-connect-workflow.json`
- Include workflow purpose in the filename for easy identification

### Importing Workflows to n8n
After creating a workflow, use the n8n MCP tools to import it:

```bash
# 1. First validate the workflow
mcp__n8n-mcp__validate_workflow

# 2. Create the workflow in n8n
mcp__n8n-mcp__n8n_create_workflow

# 3. Or update an existing workflow
mcp__n8n-mcp__n8n_update_full_workflow
```

### Workflow Development Process
1. Design and create workflow JSON in `workflows/` folder
2. Validate the workflow using MCP validation tools
3. Fix any validation errors before importing
4. Import to n8n instance using MCP create/update tools
5. Test the workflow in n8n UI
6. Document any special setup requirements in the workflow's sticky notes