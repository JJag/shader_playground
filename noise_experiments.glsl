#ifdef GL_ES
precision mediump float;
#endif

#include "utils.glsl"

float rand(vec2 st) {
    return fract(sin(dot(st, vec2(13.2,62.232))) * 23484.23);
}

uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform float u_time;

void main(){
	vec2 st = gl_FragCoord.xy/u_resolution;
    //  st -= 0.5;
     st.y *= u_resolution.y / u_resolution.x;

    
    float pct = 0.;

    float p = 15.;
    vec2 i = floor(st * p);
    vec2 f = fract(st * p);

    pct += rand(i);

    // st = f;
    vec3 color = BLACK;
    color = BLUE * pct;
	gl_FragColor = vec4( color, 1.0 );
}
