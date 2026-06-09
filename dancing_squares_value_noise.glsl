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
    return fract(sin(dot(st, vec2(13.2,62.232))) * 23484.23);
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
    );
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

    vec2 st1 = st * vec2(5.0);

    st1 += 
         1. *
        vec2(u_time) * 
        vec2(
            mod(floor(vec2(u_time) + vec2(1.0,0.0)), 2.0)
            ) * (step(0.5, fract(st1.yx / 2.0)) - 0.5) * 2.0;

    vec2 grid = floor(st1);
    st1 = fract(st1);
    float pct = box(st1, vec2(1.0), 0.9);
    
    vec2 m = 5. * u_mouse / u_resolution;
    pct += noise(m + st * 4. * (sin(u_time/3.33) + 5.0)) * 0.22;
    vec3 color = BLACK;
    color = (BLUE + noise(100. * st * pct))  * fract(pct * 6.);
    // color = vec3(st1, 1.0);
	gl_FragColor = vec4( color, 1.0 );
}
