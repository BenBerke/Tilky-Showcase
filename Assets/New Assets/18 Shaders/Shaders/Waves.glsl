// Waves.glsl, a vertex shader: Vertex() runs for every corner of every wall,
// floor, sprite and model, and may move it. Only one runs at a time.
//
// Object State is a number in the inspector's Information section. It reaches
// this shader as v.state, so the level says what moves:
//     1 = a floor that goes up and down like water
//     2 = something that sways in the wind
// It only changes the picture. Collision stays where it was.

uniform float waveHeight = 5.0;
uniform float sway = 5.0;

void Vertex(inout VertexData v) {
    if (v.kind == VERTEX_FLAT && !v.ceiling && v.state == 1) {
        v.position.y += sin(uTime * 1.6 + v.position.x * 0.02 + v.position.z * 0.015) * waveHeight;
    }
    if (v.kind == VERTEX_MODEL && v.state == 2) {
        // The higher a corner is, the further it bends.
        float high = clamp(v.position.y / 128.0, 0.0, 2.0);
        v.position.x += sin(uTime * 1.3 + v.position.z * 0.02) * sway * high;
    }
}
