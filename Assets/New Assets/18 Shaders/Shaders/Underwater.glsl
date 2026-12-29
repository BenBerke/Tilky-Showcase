// Underwater.glsl, a post shader: it runs once for every pixel of the finished
// picture. ShaderZone.lua turns it on while the player stands in the pool.
//
// The engine gives every post shader uScene (the picture), vUV (this pixel's
// place, 0 to 1), uTime and FragColor (the result). They aren't declared here.

uniform float strength = 1.0;                  // 0 = no effect
uniform vec3 tint = vec3(0.35, 0.75, 0.95);
uniform float wobble = 0.006;                  // how far the picture sways

void main() {
    // Read the picture a little to the side, more or less as time goes on.
    vec2 sway = vec2(sin(vUV.y * 18.0 + uTime * 2.2), cos(vUV.x * 14.0 + uTime * 1.7)) * wobble * strength;
    vec3 color = texture(uScene, clamp(vUV + sway, 0.0, 1.0)).rgb;

    // Things further away sink into the blue. Depth 0 is the sky.
    float murk = SceneDepth(vUV) == 0.0 ? 1.0 : clamp(LinearDepth(vUV) / 900.0, 0.0, 1.0);
    color = mix(color, color * tint, strength);
    color = mix(color, tint * 0.35, murk * 0.7 * strength);
    FragColor = vec4(color, 1.0);
}
