# Task Manager AI (Jac + byLLM)

This is a simple **task manager** built using the [Jac programming language](https://www.jac-lang.org/), enhanced with **AI capabilities** through [byLLM](https://pypi.org/project/byllm/).

## Features
- Create and list tasks with metadata (title, status, due date, priority).
- AI-powered task suggestions using Gemini LLM.
- Simple Jac program that can be extended with agents.

## Requirements
- Python 3.12+
- [Jaclang](https://pypi.org/project/jaclang/)
- [byLLM](https://pypi.org/project/byllm/)

## Setup
```bash
# Create virtual environment
python3.12 -m venv jac-env
source jac-env/bin/activate

# Install dependencies
pip install jaclang byllm

# Running the task Manager
export GEMINI_API_KEY="your-gemini-api-key"
jac run task_manager_ai.jac
