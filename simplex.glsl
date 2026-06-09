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

// Some useful functions
vec3 mod289(vec3 x) { return x - floor(x * (1.0 / 289.0)) * 289.0; }
vec2 mod289(vec2 x) { return x - floor(x * (1.0 / 289.0)) * 289.0; }
vec3 permute(vec3 x) { return mod289(((x*34.0)+1.0)*x); }

//
// Description : GLSL 2D simplex noise function
//      Author : Ian McEwan, Ashima Arts
//  Maintainer : ijm
//     Lastmod : 20110822 (ijm)
//     License :
//  Copyright (C) 2011 Ashima Arts. All rights reserved.
//  Distributed under the MIT License. See LICENSE file.
//  https://github.com/ashima/webgl-noise
//
float snoise(vec2 v) {

    // Precompute values for skewed triangular grid
    const vec4 C = vec4(0.211324865405187,
                        // (3.0-sqrt(3.0))/6.0
                        0.366025403784439,
                        // 0.5*(sqrt(3.0)-1.0)
                        -0.577350269189626,
                        // -1.0 + 2.0 * C.x
                        0.024390243902439);
                        // 1.0 / 41.0

    // First corner (x0)
    vec2 i  = floor(v + dot(v, C.yy));
    vec2 x0 = v - i + dot(i, C.xx);

    // Other two corners (x1, x2)
    vec2 i1 = vec2(0.0);
    i1 = (x0.x > x0.y)? vec2(1.0, 0.0):vec2(0.0, 1.0);
    vec2 x1 = x0.xy + C.xx - i1;
    vec2 x2 = x0.xy + C.zz;

    // Do some permutations to avoid
    // truncation effects in permutation
    i = mod289(i);
    vec3 p = permute(
            permute( i.y + vec3(0.0, i1.y, 1.0))
                + i.x + vec3(0.0, i1.x, 1.0 ));

    vec3 m = max(0.5 - vec3(
                        dot(x0,x0),
                        dot(x1,x1),
                        dot(x2,x2)
                        ), 0.0);

    m = m*m ;
    m = m*m ;

    // Gradients:
    //  41 pts uniformly over a line, mapped onto a diamond
    //  The ring size 17*17 = 289 is close to a multiple
    //      of 41 (41*7 = 287)

    vec3 x = 2.0 * fract(p * C.www) - 1.0;
    vec3 h = abs(x) - 0.5;
    vec3 ox = floor(x + 0.5);
    vec3 a0 = x - ox;

    // Normalise gradients implicitly by scaling m
    // Approximation of: m *= inversesqrt(a0*a0 + h*h);
    m *= 1.79284291400159 - 0.85373472095314 * (a0*a0+h*h);

    // Compute final noise value at P
    vec3 g = vec3(0.0);
    g.x  = a0.x  * x0.x  + h.x  * x0.y;
    g.yz = a0.yz * vec2(x1.x,x2.x) + h.yz * vec2(x1.y,x2.y);
    return 130.0 * dot(m, g);
}

float line(vec2 st) {
    return 
    1.0 - 
            smoothstep(0.095, 0.1, 
            abs(st.y - 0.5)) 
        ;
}

void main() {
    vec2 st = gl_FragCoord.xy/u_resolution.xy;
    st -= 0.5;
    st.y *= u_resolution.y/u_resolution.x;
        
    vec3 color = vec3(0.);    
    float pct = 0.0;
    for(int i = 0; i < 7; ++i) {
        vec2 st_warped = st;
        st_warped += snoise(u_time / 10. + st_warped / 4. + float(i));
        st_warped *= 3. * snoise(st + float(  i));
        float angle = 6.283 * snoise(st_warped + 1.);
        mat2 rot = mat2(cos(angle), sin(angle), -sin(angle), cos(angle));
        st_warped += vec2(2. * snoise(st_warped - 1.0), 1. * snoise(st_warped - 4.));
        
        st_warped = rot * st_warped;
        
        pct += line(st_warped);

        

        pct *= 1.0 + snoise(st * 2.);
        pct *= 1.0 + snoise(st * 2.);
        pct *= 1.0 + snoise(st_warped * 16.);
        pct *= 1.0 + 0.5 * snoise(st_warped * 32.);
    }
        
        
    vec3 c = vec3(1.0);

    pct = 1.0 - pct;

    
    pct += 0.51 * snoise(st * 3.);
    pct += 0.05 * snoise(st * 32.);
    pct += 0.05 * snoise(st * 64.);

    color = c * pct;
    color *= vec3(1.0,1.0,0.9);
    

    
    gl_FragColor += vec4(color,1.0);
}
