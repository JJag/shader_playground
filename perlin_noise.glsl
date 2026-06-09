#ifdef GL_ES
precision mediump float;
#endif

#define PI (3.14159265359)
#define TWO_PI (PI * 2.0)

vec3 BLUE = vec3(0.25,0.5,1.0);
vec3 ORANGE = vec3(1.0,0.5,0.25);
vec3 WHITE = vec3(1.0);
vec3 BLACK = vec3(0.0);


uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform float u_time;

float rand(vec2 st) {
    return fract(sin(dot(st, vec2(13.2,62.232))) * 2384.23) * 2.0 - 1.0;
}


vec2 rand2(vec2 st) {
    
    st = vec2(
        dot(st, vec2(-211.36891, 172.932)),
        dot(st, vec2(731.891, -352.518))
    );
    return fract(sin(st) * 2384.23) * 2.0 - 1.0;

}

float perlin(vec2 st) {
    vec2 i = floor(st);
    vec2 f = fract(st);
    vec2 u = f; // linear interpolation(ugly)
     u = f * f * f * (f * (6.0 * f - 15.0) + 10.0);      // quintic smoothstep
    //  u = f*f*(3.0-2.0*f);                                // cubic smoothstep

    vec2 grad_a = rand2(i + vec2(0.,0.));
    vec2 grad_b = rand2(i + vec2(1.,0.));
    vec2 grad_c = rand2(i + vec2(0.,1.));
    vec2 grad_d = rand2(i + vec2(1.,1.));

    float a = dot(grad_a, f - vec2(0.,0.));
    float b = dot(grad_b, f - vec2(1.,0.));
    float c = dot(grad_c, f - vec2(0.,1.));
    float d = dot(grad_d, f - vec2(1.,1.));

    return mix(
        mix(a, b, u.x),
        mix(c, d, u.x),
        u.y
    ) * 0.5 + 0.5;
}

float noise(vec2 st) {
    vec2 i = floor(st);
    vec2 f = fract(st);
    vec2 u = f * f * f * (f * (6.0 * f - 15.0) + 10.0);
    float a = rand(i + vec2(0.,0.));
    float b = rand(i + vec2(1.,0.));
    float c = rand(i + vec2(0.,1.));
    float d = rand(i + vec2(1.,1.));

    return mix(
        mix(a,b, u.x),
        mix(c,d, u.x),
        u.y
    ) * 0.5 + 0.5;
}

float box(vec2 _st, vec2 _size, float _smoothEdges){
    _size = vec2(0.5)-_size*0.5;
    vec2 aa = vec2(_smoothEdges*0.5);
    vec2 uv = smoothstep(_size,_size+aa,_st);
    uv *= smoothstep(_size,_size+aa,vec2(1.0)-_st);
    return uv.x*uv.y;
}

void main(){
	vec2 st = gl_FragCoord.xy/u_resolution;
    st -= 0.0;
    st.y *= u_resolution.y / u_resolution.x;

    vec2 st1 = st;

    vec2 grid = floor(st1);
    // st1 = fract(st1);
    float pct = 0.;
    // pct += box(st1, vec2(1.0), 0.9);
    
    vec2 m = 5. * u_mouse / u_resolution;

    // pct = noise(2. * vec2(u_time/ 8.) + st * 8.);
     pct = perlin(2. * vec2(u_time/ 2.) + st * 8.) / 2.0;
     pct += perlin(4. * vec2(u_time/ 4.) + st * 8.)/ 4.0; 
     pct += perlin(8. * vec2(u_time/ 8.) + st * 16.)/ 4.0; 
     pct += perlin(16. * vec2(u_time/ 6.) + st * 32.)/ 18.0; 
    vec3 color = BLACK;
    // pct = fract(pct * 1.);
    // pct = step(0.001, pct * 1.);
    color = (WHITE)  * pct;
    // color = vec3(st1, 1.0);
	gl_FragColor = vec4( color, 1.0 );
}
