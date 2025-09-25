# task_manager_ai.jac

::py::
import uuid
from datetime import datetime

tasks = []

def get_uuid():
    return str(uuid.uuid4())

def get_timestamp():
    return datetime.utcnow().isoformat()

def add_task(title, status, due_date, priority):
    task = {
        "id": get_uuid(),
        "title": title,
        "status": status,
        "due_date": due_date,
        "priority": priority,
        "created_at": get_timestamp(),
    }
    tasks.append(task)
    return task

def list_tasks():
    return tasks
::py::

import from byllm.llm { Model }

# global LLM model instance
glob llm = Model(model_name="gemini/gemini-2.0-flash", verbose=False);

# AI helper function
def suggest_task(task_list: list) -> str by llm();

with entry {
    print("Task Manager (AI Edition) initialized!");

    let t1 = add_task("Write docs", "open", "2025-12-01", "high");
    let t2 = add_task("Review PRs", "in_progress", "2025-10-10", "medium");

    print("Listing tasks:");
    for t in list_tasks() {
        print("[" + t["id"] + "] " + t["title"] + " -- " + t["status"]);
    }

    # Example AI-enhanced interaction
    let suggestion = suggest_task(list_tasks());
    print("AI Suggestion: " + suggestion);
}