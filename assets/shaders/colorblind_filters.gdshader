shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_linear_mipmap;
// 0 = off, 1 = protanopia, 2 = deuteranopia, 3 = tritanopia
uniform int mode : hint_range(0, 3) = 1;
uniform float strength : hint_range(0.0, 1.0) = 1.0;

void fragment() {
	vec3 c = texture(screen_tex, SCREEN_UV).rgb;
	vec3 o = c;
	if (mode == 1) {
		o = vec3(dot(c, vec3(0.152286, 1.052583, -0.204868)),
				 dot(c, vec3(0.114503, 0.786281, 0.099216)),
				 dot(c, vec3(-0.003882, -0.048116, 1.051998)));
	} else if (mode == 2) {
		o = vec3(dot(c, vec3(0.367322, 0.860646, -0.227968)),
				 dot(c, vec3(0.280085, 0.672501, 0.047413)),
				 dot(c, vec3(-0.011820, 0.042940, 0.968881)));
	} else if (mode == 3) {
		o = vec3(dot(c, vec3(1.255528, -0.076749, -0.178779)),
				 dot(c, vec3(-0.078411, 0.930809, 0.147602)),
				 dot(c, vec3(0.004733, 0.691367, 0.303900)));
	}
	COLOR = vec4(mix(c, o, strength), 1.0);
}