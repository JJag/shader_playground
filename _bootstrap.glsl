#ifdef GL_ES
precision mediump float;
#endif

#include "utils.glsl"

uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform float u_time;

void main(){
	vec2 st = gl_FragCoord.xy/u_resolution;
    //  st -= 0.5;
     st.y *= u_resolution.y / u_resolution.x;

    vec3 color = BLACK;
    color = vec3(st, 1.0);
	gl_FragColor = vec4( color, 1.0 );
}
