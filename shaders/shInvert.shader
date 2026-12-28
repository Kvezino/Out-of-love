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
uniform float intensity;  // 0.0 = нормальное изображение, 1.0 = полная инверсия

void main()
{
    vec4 texColor = texture2D(gm_BaseTexture, v_vTexcoord);
    
    // Инвертируем RGB цвета
    vec3 invertedColor = 1.0 - texColor.rgb;
    
    // Плавно смешиваем оригинал и инвертированную версию на основе intensity
    vec3 finalColor = mix(texColor.rgb, invertedColor, intensity);
    
    // Альфа-канал оставляем без изменений
    gl_FragColor = vec4(finalColor, texColor.a) * v_vColour;
}
