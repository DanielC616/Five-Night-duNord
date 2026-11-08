shader_type canvas_item;

uniform vec2 target_resolution = vec2(320.0, 180.0);
uniform float color_depth = 16.0;
uniform sampler2D screen_texture : hint_screen_texture, filter_nearest;

void fragment() {
	vec2 pixel_size = 1.0 / target_resolution;
	vec2 uv = floor(SCREEN_UV / pixel_size) * pixel_size;
	
	vec3 color = texture(screen_texture, uv).rgb;
	
	vec3 quantized_color = round(color * color_depth) / color_depth;
	COLOR = vec4(quantized_color, 1.0);
}
