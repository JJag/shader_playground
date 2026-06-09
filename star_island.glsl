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
    );
}

float fbm(vec2 st) {
    float gain = 0.5;
    float freq_gain = 2.0;
    float amplitude = 1.0;
    float freq = 10.;
    float value = 0.;
    const int OCTAVES = 5;
    for(int i = 0 ; i < OCTAVES; ++i) {
        value += perlin(vec2(freq * (0./10. + st))) * amplitude;
        amplitude *= gain;
        freq *= freq_gain;
    }
    value += 0.5;
    return value;
}

float star(vec2 st, int n) {
    float angle = atan(st.y, st.x);
    float r = length(st);
    return (0.3 + 0.05 * sin(angle * float(n)) - r);

}


float box(vec2 _st, vec2 _size, float _smoothEdges){
    _size = vec2(0.5)-_size*0.5;
    vec2 aa = vec2(_smoothEdges*0.5);
    vec2 uv = smoothstep(_size,_size+aa,_st);
    uv *= smoothstep(_size,_size+aa,vec2(1.0)-_st);
    return uv.x*uv.y;
}

void main(){
	vec2 st = gl_FragCoord.xy / u_resolution;
    st.y *= u_resolution.y / u_resolution.x;

    vec2 st1 = st;

    vec2 grid = floor(st1);
    float pct = 0.;
    // pct += box(st1, vec2(1.0), .9);

    vec2 m = 5. * u_mouse / u_resolution;
    
    float order =  star(st - 0.5, int(5)) * 0.9;
    float chaos =  fbm((st- 0.5) * 1.) * 1.2;

    pct = mix(order, chaos, 0.058);
    // pct = order;
// pct = 1.;


    vec3 color = BLACK;
    
    // pct = step(0.041, pct);

    if(pct < 0.023 + (sin(u_time)) * 0.002) {

        color = BLUE;
    } else if (pct < 0.055){
        color = vec3(0.9098, 0.9098, 0.6941);
    } else if(pct < 0.147) {

     color = vec3(0.2784, 0.5176, 0.2784);
     }else if(pct < 0.87) {
        color = vec3(0.1294, 0.3333, 0.1294);
     
     } else {
        color = vec3(0.698, 0.698, 0.698);
    }
    // color = WHITE * pct;
    gl_FragColor = vec4( color, 1.0 );
}
