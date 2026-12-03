#version 330 compatibility

out vec3 vNormal;
out vec3 vEyeDir;
out vec3 vMC;
out vec3 vRefractVector;
out float vAlpha; // Transparency output

uniform float uR1, uR2;
uniform float uAlpha;
const float ETA = 0.66; // 1.0 / (index of refraction for glass)
const vec3 EYE = vec3(0.0, 0.0, 0.0);

void main()
{    
    vMC = gl_Vertex.xyz;
    vec3 ECposition = (gl_ModelViewMatrix * gl_Vertex).xyz;

    // Lens vision
    vec3 P = ECposition;
    vec3 FromEyeToPt = normalize(P - EYE); // Vector from eye to point

    vec3 Center1 = vec3(0.0, 0.0, P.z - uR1);
    vec3 Normal1 = normalize((uR1 >= 0.0) ? (P - Center1) : (Center1 - P));
    
    vec3 v1 = normalize(refract(FromEyeToPt, Normal1, ETA)); // eta = in/out
    
    vec3 Center2 = vec3(0.0, 0.0, P.z + uR2);
    vec3 Normal2 = normalize((uR2 >= 0.0) ? (Center2 - P) : (P - Center2));
    
    vRefractVector = refract(v1, Normal2, 1.0 / ETA); // 1.0 / eta = out/in

    // Set transparency based on refraction
    vAlpha = uAlpha; // Adjust for desired transparency level

    gl_Position = gl_ModelViewProjectionMatrix * gl_Vertex;
}