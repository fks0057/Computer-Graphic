// make this 120 for the mac:
#version 330 compatibility

// out variables to be interpolated in the rasterizer and sent to each fragment shader:

out  vec2  vST;	  // (s,t) texture coordinates
out  vec3  vN;	  // normal vector
out  vec3  vL;	  // vector from point to light
out  vec3  vE;	  // vector from point to eye
uniform float uA=.1;
uniform float uP=.2;
vec4 vert = gl_Vertex;
uniform float uTime; // Time uniform for animation

float uLightX=0;
float uLightY=10;
float uLightZ=0;

// where the light is:

vec3 LightPosition = vec3(uLightX , uLightY, uLightZ );

void
main( )
{
	vST = gl_MultiTexCoord0.st;
    
    

    vec4 ECposition = gl_ModelViewMatrix *  gl_Vertex;  // Use modified vert
    vN = gl_NormalMatrix*normalize(gl_Normal);;  // normal vector
    vL = LightPosition - ECposition.xyz;  // vector from the point to the light
    vE = vec3( 0., 0., 0. )-ECposition.xyz;  // vector from the point to the eye (eye at origin)

    gl_Position = gl_ModelViewProjectionMatrix * vert;  // Use modified vert
}
