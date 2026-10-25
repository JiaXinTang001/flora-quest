// Check if an Instances layer exists in the new room and move the persistent player into it
if (layer_exists("Instances_1")) {
    layer = layer_get_id("Instances_1");
} else if (layer_exists("Instances")) {
    layer = layer_get_id("Instances");
}

// Reset layer depth so dynamic object depth can take control
depth = -bbox_bottom;