// Author: JJag
// Title: Three
// Description: Based on painting by Mark Rothko - Three (1950)


#ifdef GL_ES
precision mediump float;
#endif


uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform float u_time;

vec2 rand2(vec2 st) {
    return fract(42571.253 * sin(vec2(
        dot(st, vec2(521.823, 173.735)),
        dot(st, vec2(328.522, -121.268))
    ))) * 2.0 - 1.0;
}

// Returns noise in range [-1, 1]
float perlin(vec2 st) {
    vec2 st_i = floor(st);
    vec2 st_f = fract(st);
    vec2 u = st_f*st_f *(3. - 2.*st_f);
    
    vec2 grad_a = rand2(st_i + vec2(0.,0.));
    vec2 grad_b = rand2(st_i + vec2(1.,0.));
    vec2 grad_c = rand2(st_i + vec2(0.,1.));
    vec2 grad_d = rand2(st_i + vec2(1.,1.));
    
    float a = dot(grad_a, st_f - vec2(0.,0.));
    float b = dot(grad_b, st_f - vec2(1.,0.));
    float c = dot(grad_c, st_f - vec2(0.,1.));
    float d = dot(grad_d, st_f - vec2(1.,1.));
    
    return mix(
        	mix(a,b, u.x),
        	mix(c,d, u.x),
        	u.y);
}

float box(vec2 st, vec2 offset, vec2 scale) {
    st -= offset;
    st /= scale;
    return 1.0 - max(
        smoothstep(0.25, 0.55, abs(st.x)),
        smoothstep(0.25, 0.55, abs(st.y))
        );
}


void main() {
    vec2 st = gl_FragCoord.xy/u_resolution.xy;
    st -= 0.5;
    // st.y *= u_resolution.y/u_resolution.x;

    float pct = 0.;


    float box1 = box(st, vec2(-0.33,0.0), (vec2(0.32, 0.9)));
    float box2 = box(st, vec2(0.,0.0), (vec2(0.32, 0.97)));
    float box3 = box(st, vec2(0.33,0.0), (vec2(0.32, 0.8)));;

    
    vec3 color = vec3(0.);

    box1 += perlin(st * 10.) * 0.02;
    box1 += perlin(st * 50.) * 0.03;
    box1 += perlin(st * 500.) * 0.02;
    box1 = smoothstep(0.0,0.215,box1);
    box1 *= 1.0 + (perlin(st * 2.5) - 1.0) * 0.45 ;
    box1 *= 1.0 + (perlin(st * 18.) ) * 0.1 ;
    box1 *= 1.0 + (perlin(st * 6.) ) * 0.2 ;

    box2 += perlin(st * -10.) * 0.02;
    box2 += perlin(st * -50.) * 0.03;
    box2 += perlin(st * -500.) * 0.02;
    box2 = smoothstep(0.0,0.215,box2);
    box2 *= 1.0 + (perlin(st * -2.) - 1.0) * 0.6 ;
    box2 *= 1.0 + (perlin(st * -18.) ) * 0.2 ;
    box2 *= 1.0 + (perlin(st * -32.) ) * 0.1 ;

    box3 += perlin(st * -10.) * 0.02;
    box3 += perlin(st * -50.) * 0.03;
    box3 += perlin(st * -500.) * 0.02;
    box3 = smoothstep(0.0,0.215,box3);
    box3 *= 1.0 + (perlin(st * -2.) - 1.0) * 0.1 ;
    box3 *= 1.0 + (perlin(st * 18.) ) * 0.2 ;


    vec3 box1_c = box1 * vec3(1.0 - (1. + perlin(st * 14.)) * 0.2,0.1,0.1);
    vec3 box2_c = box2 * vec3(1.0,0.05,0.07);
    vec3 box3_c = box3 * vec3(0.9294, 0.7451, 0.5176);

    color += box1_c;
    color += box2_c;
    color += box3_c;

    // pct += perlin((st + 3.) * 100.) * 0.1;
    // pct += perlin((st - 3.) * 10.) * 0.1;
    // color *= pct;
    gl_FragColor += vec4(color,1.0);
}