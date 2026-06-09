// Author: JJag
// Title: Abstract shapes
// Description: Inpired by Jackson Pollock - Number 14 gray (1948)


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
        st_warped += perlin(st_warped + float(i));
        st_warped *= 41. * perlin(st + float( 20 * i));
        float angle = 6.283 * perlin(st_warped + 4.);
        mat2 rot = mat2(cos(angle), sin(angle), -sin(angle), cos(angle));
        st_warped += vec2(2. * perlin(st_warped - 5.0), 2. * perlin(st_warped - 4.));
        
        st_warped = rot * st_warped;
        
        pct += line(st_warped);

        

        pct *= 1.0 + perlin(st * 4.);
        pct *= 1.0 + perlin(st * 8.);
        pct *= 1.0 + perlin(st_warped * 16.);
        pct *= 1.0 + 0.5 * perlin(st_warped * 32.);
    }
        
        
    vec3 c = vec3(1.0);

    pct = 1.0 - pct;

    
    pct += 0.1 * perlin(st * 16.);
    pct += 0.05 * perlin(st * 32.);
    pct += 0.05 * perlin(st * 64.);

    color = c * pct;
    color *= vec3(1.0,1.0,0.9);
    

    
    gl_FragColor += vec4(color,1.0);
}