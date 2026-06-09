
#ifdef GL_ES
precision mediump float;
#endif

uniform vec2 u_resolution;
uniform vec2 u_mouse;
uniform float u_time;

vec2 fromPolar(float r,float a){
    return r*vec2(cos(a),sin(a));
}

float rand(vec2 st){
    return fract(sin(dot(st,vec2(13.2,62.232)))*2384.23)*2.-1.;
}

vec2 getPoint(vec2 i_st){
    return fract(vec2(rand(i_st),rand(i_st+10.)));
}

float noise(vec2 st){
    vec2 i=floor(st);
    vec2 f=fract(st);
    vec2 u=f*f*f*(f*(6.*f-15.)+10.);
    float a=rand(i+vec2(0.,0.));
    float b=rand(i+vec2(1.,0.));
    float c=rand(i+vec2(0.,1.));
    float d=rand(i+vec2(1.,1.));
    
    return mix(
        mix(a,b,u.x),
        mix(c,d,u.x),
        u.y
    );
}

vec2 getPoint2(vec2 i_st){
    float r=(noise(100.*i_st)+1.)/2.;// [0, 0.5]
    float angle=3.1415*(noise(32.13*i_st));
    vec2 coords=fromPolar(r,angle);
    coords=coords*.5+.5;
    return coords;
}
void main(){
    
    float grid=15.;
    vec2 st=gl_FragCoord.xy/u_resolution.xy;
    float aspect=u_resolution.x/u_resolution.y;
    st.x*=aspect;
    
    float m_dist=distance(st,u_mouse/u_resolution*vec2(aspect,1.))*grid;
    float m_dist2=1000.;
    vec3 color=vec3(1.,.5,.25);
    vec3 color2=vec3(1.,.5,.25);
    
    vec2 i_st=floor(st*grid);
    vec2 f_st=fract(st*grid);
    vec2 point_=getPoint2(i_st);
    // if(distance(point_, f_st) < 0.03) {
        //     gl_FragColor = vec4(1.0,1.0,0.0,1.0);
        //     return;
    // }
    
    // if(f_st.y < 0.01 || f_st.x < 0.025) {
        //     gl_FragColor = vec4(1.0,0.0,0.0,1.0);
        //     return;
    // }
    
    // Iterate through the points positions
    for(int i=0;i<9;i++){
        vec2 d=vec2(mod(float(i),3.)-1.,float(i/3-1));
        
        float dist=distance(
            f_st,
            (d+getPoint2(i_st+d))
        );
        
        if(dist<=m_dist){
            m_dist2=m_dist;
            m_dist=dist;
            color2=color;
            color=vec3((rand(i_st+d)+1.)/2.);
        }else if(dist<=m_dist2){
            m_dist2=dist;
            color2=vec3((rand(i_st+d)+1.)/2.);
        }
        
    }
    
    // Show isolines
    // color -= step(.7,abs(sin(10.0*(m_dist - m_dist2))))*.3;
    // color -= step(.7,abs(sin(10.0*(m_dist - m_dist2))))*.3;
    
    // color=vec3(1.)*smoothstep(0.,.05,m_dist2-m_dist);
    color = color * step(0.5,fract(6. * (m_dist2 - m_dist + u_time/10.)));
    
    gl_FragColor=vec4(color,1.);
}
