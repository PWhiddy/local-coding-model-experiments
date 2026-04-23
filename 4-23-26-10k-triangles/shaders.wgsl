struct Uniforms {
    time: f32,
}

@group(0) @binding(0)
var<uniform> u: Uniforms;

struct VSOutput {
    @builtin(position) pos: vec4<f32>,
    @location(0) color: vec3<f32>,
}

@vertex
fn vs(
    @location(0) pos: vec2<f32>,
    @location(1) color: vec3<f32>,
) -> VSOutput {
    // Derive per-triangle orbit phase from position
    let phase = pos.x * 6.28318 + pos.y * 3.14159;
    // Orbit radius scales with distance from center
    let orbit_r = 0.1 + length(pos) * 0.15;
    let angle = u.time * 1.5 + phase;
    let offset = vec2<f32>(cos(angle), sin(angle)) * orbit_r;

    var out: VSOutput;
    out.pos = vec4<f32>(pos + offset, 0.0, 1.0);
    out.color = color;
    return out;
}

@fragment
fn fs(@location(0) color: vec3<f32>) -> @location(0) vec4<f32> {
    return vec4<f32>(color, 1.0);
}
