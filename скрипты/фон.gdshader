shader_type canvas_item;

uniform vec3 c_red : source_color = vec3(0.87, 0.27, 0.23);
uniform vec3 c_blue : source_color = vec3(0.0, 0.42, 0.71);
uniform vec3 c_dark : source_color = vec3(0.09, 0.14, 0.15);

void fragment() {
	vec2 p = (UV - 0.5) * 2.0;
	float ang = atan(p.y, p.x) + TIME * 0.4 - length(p) * 3.0;
	vec2 w = vec2(cos(ang), sin(ang)) * length(p) * 6.0;
	for (int i = 0; i < 4; i++) { w += sin(w.yx + TIME + float(i)); }
	float t = clamp(0.5 + 0.5 * sin(w.x + w.y), 0.0, 1.0);
	COLOR = vec4(mix(mix(c_dark, c_blue, smoothstep(0.15, 0.6, t)), c_red, smoothstep(0.6, 0.95, t)), 1.0);
}
