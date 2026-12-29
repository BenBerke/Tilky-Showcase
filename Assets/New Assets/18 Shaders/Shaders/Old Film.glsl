// Old Film.glsl, a post shader: black and white, dark corners, flicker and
// grain. Everything with Shader Mask 1 keeps its colours.
//
// The Shader Mask is a number from 0 to 255 in the inspector's Information
// section. The robot in the film room has 1, so it is the only thing in colour.

uniform float grain = 0.08;
uniform float corners = 0.55;

float Noise(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }

void main() {
    vec3 color = texture(uScene, vUV).rgb;
    float frame = floor(uTime * 18.0);                         // 18 pictures a second
    if (SurfaceMask(vUV) != 1) {
        float grey = dot(color, vec3(0.299, 0.587, 0.114));    // how bright it is
        color = grey * vec3(1.05, 0.98, 0.86);
    }
    color += (Noise(gl_FragCoord.xy + frame) - 0.5) * grain;
    color *= 0.94 + 0.06 * Noise(vec2(frame, 3.0));
    vec2 middle = vUV - 0.5;
    color *= 1.0 - corners * dot(middle, middle) * 2.0;
    FragColor = vec4(clamp(color, 0.0, 1.0), 1.0);
}
