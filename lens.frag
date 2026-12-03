#version 330 compatibility

in vec3 vRefractVector;
in float vAlpha;


uniform samplerCube uCubeMap;

void main()
{
    vec3 refractedColor = texture(uCubeMap, vRefractVector).rgb;
    gl_FragColor  = vec4(refractedColor, vAlpha); // Apply transparency
}