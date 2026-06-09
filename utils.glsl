
#define PI (3.14159265359)
#define TWO_PI (PI * 2.0)

vec3 BLUE = vec3(0.25,0.5,1.0);
vec3 ORANGE = vec3(1.0,0.5,0.25);
vec3 WHITE = vec3(1.0);
vec3 BLACK = vec3(0.0);

vec2 rotate2D(vec2 _st, float _angle){
    _st -= 0.5;
    _st =  mat2(cos(_angle),-sin(_angle),
                sin(_angle),cos(_angle)) * _st;
    _st += 0.5;
    return _st;
}


mat3 I = mat3(
    1.0,0.0,0.0,
    0.0,1.0,0.0,
    0.0,0.0,1.0
);

float box(vec2 _st, vec2 _size, float _smoothEdges){
    _size = vec2(0.5)-_size*0.5;
    vec2 aa = vec2(_smoothEdges*0.5);
    vec2 uv = smoothstep(_size,_size+aa,_st);
    uv *= smoothstep(_size,_size+aa,vec2(1.0)-_st);
    return uv.x*uv.y;
}