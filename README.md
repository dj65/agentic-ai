# Agentic AI - Property Tax Website Navigation, Search, Calculation & Report

This project demonstrates **tool calling with LangGraph** through an interactive notebook that navigates property tax websites, searches for properties, calculates taxes, and generates reports.

## 📋 Overview

The `notebooks/property_tax_website_navigation_search_calculation_and_report.ipynb` notebook showcases how to build agentic workflows using:

- **LangGraph**: A library for building stateful, multi-agent applications
- **MCP (Model Context Protocol)**: Standardized protocol for connecting AI models with tools and data sources
- **Playwright-MCP**: Browser automation toolkit providing web navigation, element interaction, and page scraping capabilities via MCP
- **Tool Calling**: Dynamic function invocation by AI agents to interact with external systems via MCP
- **OpenAI Structured Output**: Ensures reliable JSON responses from the LLM for deterministic tool execution
- **Web Navigation**: Automated browsing of property tax assessment websites using Playwright-MCP tools
- **Data Processing**: Searching properties and calculating tax amounts
- **Report Generation**: Creating structured reports from gathered information

### Model Used

This notebook utilizes **Qwen3.5-27B**, a powerful open-source language model optimized for:
- Complex reasoning tasks
- Tool calling with high accuracy
- Structured output generation
- Multi-step agentic workflows

### Playwright-MCP Tools

The agent leverages the **Playwright-MCP** suite of tools to interact with web pages, including:

| Tool | Description |
|------|-------------|
| `browser_navigate` | Navigate to a specific URL |
| `browser_click` | Click on page elements by selector or text |
| `browser_fill` | Fill out form fields and input boxes |
| `browser_screenshot` | Capture screenshots of the current page state |
| `browser_get_text` | Extract text content from page elements |
| `browser_wait_for` | Wait for specific conditions before proceeding |

These tools enable the agent to autonomously navigate property tax websites, search for properties, extract relevant data, and compile reports.

### What the Notebook Demonstrates

1. **Agent State Management**: How LangGraph maintains conversation state across multiple tool calls
2. **MCP Integration**: Connecting to Playwright-MCP through the Model Context Protocol for standardized interactions
3. **Tool Definition & Registration**: Defining custom tools that agents can invoke via MCP
4. **OpenAI Structured Output**: Using structured output schemas to ensure reliable JSON responses from Qwen3.5-27B
5. **Sequential Workflows**: Chaining multiple operations (navigate → search → calculate → report) using Playwright-MCP browser automation
6. **Error Handling**: Graceful handling of web navigation failures, element not found errors, and data parsing issues
7. **Real-world Application**: Practical example of automating property tax research tasks with browser automation

## 🛠️ Prerequisites

- **Python 3.12** (as specified in `.python-version`)
- **Node.js** (required for Playwright-MCP dependencies)
- **UV** package manager (recommended) or pip
- **LLM Host Configuration**: Access to an LLM API endpoint running Qwen3.5-27B
- **Git**: For cloning the repository

## 📦 Installation & Setup

### Step 1: Clone the Repository

Clone the project from GitHub:

```bash
git clone https://github.com/dj65/agentic-ai.git
cd agentic-ai
```

### Step 2: Install UV Package Manager

If you don't have UV installed, add it to your system:

```bash
curl -LsSf https://astral.sh/uv/install.sh | sh
# Or using pip
pip install uv
```

### Step 3: Create and Activate Virtual Environment

Using UV (recommended):

```bash
uv venv .venv --python 3.12
source .venv/bin/activate
```

Or using standard Python:

```bash
python -m venv .venv
source .venv/bin/activate
```

### Step 4: Install Node.js Dependencies

**Important**: Run this command after setting up your virtual environment to install Playwright-MCP browser dependencies:

```bash
make install_node
```

This installs the required Node.js packages and Playwright browsers that certain dependencies need.

### Step 5: Install Python Dependencies

Using UV (recommended):

```bash
uv pip sync pyproject.toml
```

Or using pip:

```bash
pip install -e ".[dev]"
```

### Step 6: Configure LLM Host Environment Variable

Set the `LLM_HOST` environment variable to point to your Qwen3.5-27B model endpoint. This is required for the notebook to communicate with the language model:

**For bash/zsh:**
```bash
export LLM_HOST="your-qwen-endpoint-url"
# Example for vLLM: export LLM_HOST="http://localhost:11434"
```

**For fish shell:**
```fish
set -x LLM_HOST "your-qwen-endpoint-url"
```

**To make it persistent**, add the above to your `~/.bashrc`, `~/.zshrc`, or equivalent shell configuration file.

> **Note**: Ensure your LLM server supports OpenAI-compatible API endpoints with structured output capabilities for Qwen3.5-27B.

## 🚀 Running the Notebook

Once your environment is set up and `LLM_HOST` is configured, you can run the notebook:

### Option 1: Jupyter Lab

```bash
jupyter lab notebooks/property_tax_website_navigation_search_calculation_and_report.ipynb
```

### Option 2: Jupyter Notebook

```bash
jupyter notebook notebooks/property_tax_website_navigation_search_calculation_and_report.ipynb
```

## 📁 Project Structure

```
agentic-ai/
├── .python-version          # Python version specification (3.12)
├── pyproject.toml           # Project dependencies and configuration
├── Makefile                # Build automation commands
├── notebooks/
│   └── property_tax_website_navigation_search_calculation_and_report.ipynb  # Main notebook
└── README.md               # This file
```

## 🔧 Available Make Commands

| Command | Description |
|---------|-------------|
| `make install_node` | Install Node.js dependencies and Playwright browsers required by the project |

## 🧪 Development Workflow

1. **Clone repository**: Follow Step 1 above
2. **Install dependencies**: Follow Steps 2-5 above (including Playwright-MCP setup)
3. **Configure LLM_HOST**: Set the environment variable as described in Step 6 (pointing to Qwen3.5-27B)
4. **Run tests**: `make test` (TODO)
5. **Lint code**: `make lint` (TODO)
6. **Format code**: `make format` (TODO)
7. **Execute notebook**: Open and run cells in Jupyter

## 📝 Notes

- Ensure you have a stable internet connection as the notebook may need to access external property tax websites
- The `LLM_HOST` environment variable must be set before running the notebook
- Your LLM server must support **OpenAI Structured Output** for reliable tool calling with Qwen3.5-27B
- Playwright-MCP requires browser binaries to be installed (handled by `make install_node`)
- Some tools may require additional API keys or credentials - check the notebook for any configuration requirements
- The notebook is designed to be executed sequentially; some cells depend on previous outputs

## 🔗 Resources

- [LangGraph Documentation](https://langchain-ai.github.io/langgraph/)
- [MCP (Model Context Protocol)](https://modelcontextprotocol.io/)
- [Playwright-MCP](https://github.com/microsoft/playwright-mcp)
- [OpenAI Structured Output](https://platform.openai.com/docs/guides/structured-outputs)
- [Qwen3.5-27B Model](https://huggingface.co/Qwen/Qwen3.5-27B)
- [UV Package Manager](https://github.com/astral-sh/uv)
- [Jupyter Notebook Guide](https://jupyter.org/documentation)
- [Project Repository](https://github.com/dj65/agentic-ai)

---

*This project is part of the Agentic AI series demonstrating practical applications of LLM-based agents with MCP tool calling, Playwright-MCP browser automation, OpenAI Structured Output, and Qwen3.5-27B.*
