# app.py

import time
import socket
from datetime import datetime

# --- Configuration ---
LOG_INTERVAL_SECONDS = 5
# ---------------------

def get_hostname():
    """Gets the hostname of the machine running the code."""
    return socket.gethostname()

def main():
    """The main loop of the application."""
    print("--- Starting Pi Docker Test Application (2)---")
    print(f"Running on Host (my Mac): {get_hostname()}")
    print("-" * 40)
    
    counter = 0
    while True:
        current_time = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        
        # Log the status
        log_message = f"[{current_time}] Ping #{counter}: Successfully running on {get_hostname()}"
        print(log_message)
        
        # Increment counter and wait
        counter += 1
        time.sleep(LOG_INTERVAL_SECONDS)

if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        print("\n--- Application stopped by user (Ctrl+C) ---")
    except Exception as e:
        print(f"\n--- An unexpected error occurred: {e} ---")