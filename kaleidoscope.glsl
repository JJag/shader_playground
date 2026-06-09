// Author @patriciogv - 2015
// http://patriciogonzalezvivo.com

#ifdef GL_ES
precision mediump float;
#endif

uniform sampler2D u_tex0;
uniform vec2 u_tex0Resolution;

uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform float u_time;


vec2 to_polar(vec2 p) {
    p -= 0.5;
    float angle= atan(p.y, p.x);
    float r = length(p);
	return vec2(angle, r);    
}

vec2 from_polar(vec2 angle_r) {
    float angle = angle_r.x;
    float r = angle_r.y;
    return 0.5 + vec2(
        cos(angle) * r,
        sin(angle) * r
    );
}

void main () {
    vec2 st = gl_FragCoord.xy/u_resolution.xy;
    
    vec2 st1 = st;
    
    vec4 color = vec4(st.x,st.y,0.0,1.0);
    
    vec2 polar = to_polar(st);
    polar.y += -0.5;
    // polar.y *= sin(u_time);
    // 0..12
    float N = 12.;
    float f_angle = fract(polar.x / 6.283 * N);
    float i_angle = floor(polar.x / 6.283 * N);

    polar.x = f_angle; 
    float sign = mod(i_angle, 2.0) == 0.0 ? 1.0: -1.0;
    if(sign == -1.0) {
        polar.x = 1. - f_angle;
    }
    
    st = from_polar(polar);

    
    
    st -= 0.5;
    float t = u_time;
    st = mat2(cos(t), -sin(t), sin(t), cos(t)) * st;
    st += 0.5;
    
    // st = st1;
    color = texture2D(u_tex0,st);
    // color = vec4(st.x,st.y,0.1, 1.0);
    gl_FragColor = color;
}