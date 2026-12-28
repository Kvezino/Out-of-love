attribute vec3 in_Position;
attribute vec4 in_Colour;
attribute vec2 in_TextureCoord;

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    vec4 object_space_pos = vec4(in_Position.x, in_Position.y, in_Position.z, 1.0);
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * object_space_pos;
    
    v_vColour = in_Colour;
    v_vTexcoord = in_TextureCoord;
}
//######################_==_YOYO_SHADER_MARKER_==_######################@~varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform float time;
uniform float intensity;

// Функция для генерации случайного шума
float random(vec2 uv) {
    return fract(sin(dot(uv.xy, vec2(12.9898, 78.233))) * 43758.5453123);
}

// Функция для генерации более качественного шума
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
    
    // Статический шум
    float staticNoise = random(v_vTexcoord * time);
    
    // Бегущий шум
    float movingNoise = noise(v_vTexcoord * 100.0 + time * 10.0);
    
    // Комбинируем шумы
    float totalNoise = (staticNoise * 0.6 + movingNoise * 0.4);
    
    // Применяем шум к цвету
    vec3 noisyColor = texColor.rgb + (totalNoise - 0.5) * intensity * 0.5;
    
    // Добавляем лёгкое искажение
    float distortion = (noise(vec2(time * 0.5, 0.0)) - 0.5) * intensity * 0.1;
    vec2 distortedUV = v_vTexcoord + vec2(distortion, 0.0);
    
    // Повторно читаем текстуру с искажением
    vec4 distortedColor = texture2D(gm_BaseTexture, distortedUV);
    
    // Смешиваем оригинал с искажённым
    vec3 finalColor = mix(texColor.rgb, distortedColor.rgb, intensity * 0.3);
    
    // Добавляем шум
    finalColor = noisyColor;
    
    gl_FragColor = vec4(finalColor, texColor.a) * v_vColour;
}
