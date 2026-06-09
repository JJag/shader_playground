#ifdef GL_ES
precision mediump float;
#endif

#include "utils.glsl"

uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform float u_time;


void main(){
	vec2 st = gl_FragCoord.xy/u_resolution;
     st -= 0.5;
     st.y *= u_resolution.y / u_resolution.x;


    float angle = atan(st.y, st.x);
    float r = length(st);


    float value = 0.0;

    value += 0.5 + 0.5 * sin(angle * 5.) - r;

    value = 1.0 - 1000. * abs( 0.25 + sin(angle*5.) * 0.06 - r);
    vec3 color = BLACK;
    color = vec3(1.0) * value;
	gl_FragColor = vec4( color, 1.0 );
}
