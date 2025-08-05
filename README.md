# n8n Workflow Development Hub

A comprehensive workspace for creating, testing, and managing n8n workflows using Claude Code with integrated MCP (Model Context Protocol) support. This repository provides direct integration with your n8n cloud instance and includes thousands of ready-to-use workflow templates.

## 🚀 Quick Start

### Prerequisites
- [Claude Code](https://claude.ai/code) installed
- n8n cloud instance (or self-hosted)
- n8n API key

### Setup Instructions

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd n8n
   ```

2. **Initialize git submodules**
   ```bash
   git submodule update --init --recursive
   ```

3. **Create environment file**
   ```bash
   cp .env.example .env
   ```
   
   Edit `.env` and add your credentials:
   ```
   N8N_API_URL=https://your-instance.app.n8n.cloud
   N8N_API_KEY=your-api-key-here
   ```

4. **Start Claude Code with MCP**
   ```bash
   ./claude.sh
   # Or manually:
   export $(cat .env | grep -v '^#' | xargs)
   claude code
   ```

## 📚 Repository Structure

```
n8n/
├── .mcp.json              # MCP server configuration
├── .env                   # Environment variables (create from .env.example)
├── .gitignore            # Git ignore rules
├── CLAUDE.md             # Claude Code instructions and guidelines
├── claude.sh             # Helper script to launch Claude Code
├── workflows/            # Your custom workflows directory
├── awesome-n8n-templates/ # Curated n8n workflow templates (submodule)
│   ├── AI_Research_RAG_and_Data_Analysis/
│   ├── Gmail_and_Email_Automation/
│   ├── Telegram/
│   ├── Google_Drive_and_Google_Sheets/
│   ├── WordPress/
│   ├── Discord/
│   ├── Slack/
│   └── ... (20+ categories)
└── n8n-workflows/        # Large workflow collection (submodule)
    ├── workflows/        # 2,055+ workflow JSON files
    ├── Documentation/    # Category-specific guides
    ├── api_server.py    # Fast search API
    └── static/          # Web interface
```

## 🔧 Features

### 1. **MCP Integration**
- Direct API access to your n8n instance
- Create, update, and manage workflows programmatically
- Validate workflows before deployment
- Real-time synchronization

### 2. **Claude Code Integration**
- AI-powered workflow development
- Intelligent code completion
- Workflow validation and optimization
- Natural language to workflow conversion

### 3. **Workflow Templates**

#### **awesome-n8n-templates/** (Curated Collection)
- 300+ professionally crafted workflows
- Organized by use case and department
- Categories include:
  - AI & LLMs (OpenAI, Gemini, Claude)
  - Email Automation (Gmail, Outlook)
  - Social Media (Telegram, Discord, Slack)
  - Document Processing (PDF, Google Docs)
  - Database Integration
  - And many more...

#### **n8n-workflows/** (Comprehensive Library)
- 2,055+ workflows covering 365 integrations
- Advanced search and filtering system
- Performance-optimized documentation
- Run the search interface:
  ```bash
  cd n8n-workflows
  pip install -r requirements.txt
  python run.py
  # Visit http://localhost:8000
  ```

## 💻 Development Workflow

### Creating a New Workflow

1. **Start Claude Code and describe what you need**
   ```
   "Create a workflow that monitors Slack messages and creates Linear tickets for bug reports"
   ```

2. **Claude will help you:**
   - Design the workflow structure
   - Configure the necessary nodes
   - Set up authentication
   - Add error handling

3. **Save and deploy**
   - The workflow will be saved to the `workflows/` directory
   - Claude can deploy it directly to your n8n instance
   - Or you can import the JSON file manually in n8n UI

### Finding Templates

1. **Browse the curated collection**
   - Check `awesome-n8n-templates/` folder
   - Organized by category (Gmail, Slack, AI, etc.)
   - Each template includes a descriptive name

2. **Search the comprehensive library**
   - Navigate to `n8n-workflows/` and run the search interface
   - Filter by integration, complexity, or use case
   - View workflow diagrams before importing

3. **Ask Claude for help**
   - "Show me workflows that integrate Slack with Google Sheets"
   - "Find email automation templates"
   - Claude can search and explain any template

## 🔍 What Claude Can Do For You

Claude has direct access to your n8n instance and can:

### Workflow Management
- Create new workflows and deploy them instantly
- Update existing workflows with improvements
- List and search through your workflows
- Delete workflows you no longer need

### Help You Find the Right Nodes
- Search for nodes by functionality ("find nodes for sending emails")
- Show documentation for any node
- Explain how to configure specific nodes
- Suggest the best nodes for your use case

### Validate and Test
- Check if your workflow will work before deploying
- Test webhook workflows
- Identify configuration errors
- Suggest fixes for common problems

### Discover Templates
- Search thousands of community templates
- Find workflows that use specific integrations
- Adapt templates to your needs
- Explain how complex workflows work

## 📝 Best Practices

### Workflow Development
1. Always save workflows to the `workflows/` directory
2. Use descriptive names (e.g., `slack-to-linear-ticket-automation.json`)
3. Test workflows thoroughly before deployment
4. Include error handling nodes
5. Document complex logic with sticky notes

### Security
- Never commit API keys or credentials
- Use environment variables for sensitive data
- Store credentials in n8n's credential system
- Review workflows for hardcoded secrets

### Version Control
- Commit workflow JSON files to track changes
- Use meaningful commit messages
- Tag stable workflow versions
- Document breaking changes

## 🤖 Working with Claude Code

### What you can ask Claude to do:

**Create workflows from scratch:**
- "Create a workflow that monitors RSS feeds and posts summaries to Slack"
- "Build an automation that syncs Google Sheets with Notion"
- "Make a workflow that processes form submissions and sends emails"

**Find and adapt templates:**
- "Show me all workflows that use OpenAI"
- "Find email automation examples"
- "What templates are available for Telegram bots?"

**Improve existing workflows:**
- "Add error handling to this workflow"
- "Make this workflow run faster"
- "How can I reduce API calls in this automation?"

**Troubleshoot problems:**
- "My webhook isn't triggering - help me debug"
- "This workflow times out with large datasets"
- "The API returns an error 401"

## 📚 Additional Resources

- [n8n Documentation](https://docs.n8n.io)
- [n8n Community](https://community.n8n.io)
- [Claude Code Documentation](https://docs.anthropic.com/en/docs/claude-code)
- [MCP Protocol Specification](https://modelcontextprotocol.io)

## 🐛 Troubleshooting

### Common Issues

1. **MCP tools not available**
   - Ensure `.mcp.json` is properly configured
   - Check environment variables are set
   - Restart Claude Code

2. **API connection errors**
   - Verify n8n instance URL
   - Check API key permissions
   - Ensure instance is accessible

3. **Workflow validation failures**
   - Check node type compatibility
   - Verify required fields are populated
   - Ensure connections are valid

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Add your workflows to `workflows/`
4. Update documentation if needed
5. Submit a pull request

## 📄 License

This repository contains workflow templates from various sources. Please refer to individual workflow files for specific licensing information.

---

**Need help?** Ask Claude Code for assistance or visit the [n8n community forum](https://community.n8n.io).