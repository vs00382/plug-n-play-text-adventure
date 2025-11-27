Key Formatting Points

    id (String): A unique string key for that scene. Used to navigate.

    title (String): The heading for the scene.

    description (String): The main body text.

    image (Optional String): File path to a static image/asset (easy to swap).

    choices (Array of Objects): The available player actions.

        text (String): What the player sees on the button.

        next_scene_id (String): The id of the scene to load next.

        effect (Optional Object): Used for game mechanics (e.g., changing the reality_drift score).