#version 120

varying vec2 lmcoord;
varying vec2 texcoord;
varying vec4 glcolor;
uniform float frameTimeCounter;

void main() {
	gl_Position = ftransform();
	texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
	lmcoord  = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
	glcolor = gl_Color;
	float waver = sin(frameTimeCounter + 1);
	float waveb = sin(frameTimeCounter + 2);
	float waveg = sin(frameTimeCounter + 3);
	glcolor = gl_Color + vec4(waver,waveb,waveg,1);
}
//快拿去恶搞朋友吧