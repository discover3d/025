shader_type canvas_item;

uniform sampler2D viewport_texture; // Texture capturing light information
uniform int light_layer_to_hide : hint_range(0, 31); // Light layer to hide the sprite

void fragment() {
    vec4 light_info = texture(viewport_texture, SCREEN_UV);

    bool is_in_light_layer = (int(light_info.a) & (1 << light_layer_to_hide)) != 0;

    if (is_in_light_layer) {
        discard; // Make sprite invisible in the specified light layer
    } else {
        COLOR = texture(TEXTURE, UV); // Render sprite normally
    }
}