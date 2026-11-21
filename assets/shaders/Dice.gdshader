shader_type canvas_item;
uniform vec4 target_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
void fragment() {
    vec4 tex = texture(TEXTURE, UV);
    // Keeps the shape's transparency, but paints the pixels with target_color
    COLOR = vec4(target_color.rgb, tex.a * target_color.a);
}