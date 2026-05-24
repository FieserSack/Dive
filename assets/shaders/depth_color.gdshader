shader_type canvas_item;

uniform float depth : hint_range(0.0, 2000.0) = 0.0;
uniform float max_depth : hint_range(100.0, 3000.0) = 800.0;

void fragment() {
	float t = clamp(depth / max_depth, 0.0, 1.0);
	vec3 shallow = vec3(0.32, 0.62, 0.82);
	vec3 deep = vec3(0.06, 0.10, 0.26);
	COLOR = vec4(mix(shallow, deep, t), 1.0);
}
