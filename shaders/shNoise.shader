//
// Simple passthrough vertex shader
//
attribute vec3 in_Position;                  // (x,y,z)
//attribute vec3 in_Normal;                  // (x,y,z)     unused in this shader.	
attribute vec4 in_Colour;                    // (r,g,b,a)
attribute vec2 in_TextureCoord;              // (u,v)

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    vec4 object_space_pos = vec4( in_Position.x, in_Position.y, in_Position.z, 1.0);
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * object_space_pos;
    
    v_vColour = in_Colour;
    v_vTexcoord = in_TextureCoord;
}

//######################_==_YOYO_SHADER_MARKER_==_######################@~varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float time;
uniform float intensity;

float random(vec2 uv) {
    return fract(sin(dot(uv.xy, vec2(12.9898, 78.233))) * 43758.5453123);
}

float noise(vec2 uv) {
    vec2 i = floor(uv);
    vec2 f = fract(uv);
    
    float a = random(i);
    float b = random(i + vec2(1.0, 0.0));
    float c = random(i + vec2(0.0, 1.0));
    float d = random(i + vec2(1.0, 1.0));
    
    vec2 u = f * f * (3.0 - 2.0 * f);
    
    return mix(mix(a, b, u.x), mix(c, d, u.x), u.y);
}

void main() {
    vec4 texColor = texture2D(gm_BaseTexture, v_vTexcoord);
    
    // Многослойный шум
    float n1 = noise(v_vTexcoord * 10.0 + time);
    float n2 = noise(v_vTexcoord * 20.0 - time * 2.0);
    float n3 = noise(v_vTexcoord * 40.0 + time * 3.0);
    
    // Комбинируем слои
    float combinedNoise = n1 * 0.5 + n2 * 0.3 + n3 * 0.2;
    
    // Применяем шум
    vec3 noisyColor = texColor.rgb;
    noisyColor += (combinedNoise - 0.5) * intensity;
    
    gl_FragColor = vec4(noisyColor, texColor.a) * v_vColour;
}
