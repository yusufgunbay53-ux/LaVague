import os
from lavague.core import ActionEngine, WorldModel
from lavague.core.agents import WebAgent
from lavague.drivers.selenium import SeleniumDriver
from lavague.gradio import GradioAgentDemo

def main():
    # Fetch port from environment variable for Render
    port = int(os.environ.get("PORT", 7860))

    # Initialize Selenium driver in headless mode
    selenium_driver = SeleniumDriver(headless=True)

    # Initialize Action Engine and World Model
    action_engine = ActionEngine(selenium_driver)
    world_model = WorldModel()

    # Initialize Web Agent
    agent = WebAgent(world_model, action_engine)

    # Pre-set a default URL
    agent.get("https://huggingface.co/docs")

    # Initialize and launch Gradio demo
    # Note: GradioAgentDemo is imported from lavague.gradio
    demo = GradioAgentDemo(
        objective="Go on the quicktour of PEFT",
        instructions=None,
        agent=agent
    )

    # Launch with the specified port.
    # We set share=False for production deployments.
    demo.launch(server_port=port, share=False)

if __name__ == "__main__":
    main()
