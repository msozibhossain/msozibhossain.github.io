vec3 N = normalize(normal);
vec3 L = normalize(lightPos - fragPos);
vec3 V = normalize(viewPos - fragPos);
vec3 R = reflect(-L, N);
float diff = max(dot(N, L), 0.0);
float spec = diff > 0.0
    ? pow(max(dot(R, V), 0.0), k) : 0.0;
float d = length(lightPos - fragPos);
float f = 1.0/(1.0 + 0.09*d + 0.032*d*d);
vec3 color = ka*Ia
    + f*(kd*diff + ks*spec)*Ip;
FragColor = vec4(color, 1.0);
