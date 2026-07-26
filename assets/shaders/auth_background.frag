#version 320 es

precision highp float;

#include <flutter/runtime_effect.glsl>

layout(location = 0) uniform vec2 uResolution;
layout(location = 1) uniform float uTime;
layout(location = 2) uniform vec2 uMouse;

layout(location = 0) out vec4 fragColor;

// Premium Nocturno violet tones (see lib/core/theme/app_colors.dart)
const vec3 colorLaserA = vec3(0.545, 0.361, 0.965); // primary500 #8B5CF6
const vec3 colorLaserB = vec3(0.769, 0.710, 0.992); // primary300 #C4B5FD
const vec3 colorSparkle = vec3(1.0, 1.0, 1.0);
const vec3 colorDark = vec3(0.035, 0.035, 0.043); // bgPrimary #09090B
const vec3 colorGlow = vec3(0.427, 0.157, 0.851); // primary700 #6D28D9

float hash(vec2 p) {
  p = fract(p * vec2(123.34, 456.21));
  p += dot(p, p + 45.32);
  return fract(p.x * p.y);
}

float beam(vec2 p, float offset, float speed) {
  float angle = sin(uTime * speed + offset) * 0.5;
  vec2 dir = vec2(cos(angle), sin(angle));
  float d = abs(dot(p, dir));
  return smoothstep(0.02, 0.0, d) * smoothstep(1.5, 0.0, length(p));
}

void main() {
  vec2 fragCoord = FlutterFragCoord().xy;
  vec2 uv = fragCoord / uResolution;
  vec2 p = (fragCoord * 2.0 - uResolution) / min(uResolution.x, uResolution.y);

  // Rotating stage lasers
  float lasers = 0.0;
  lasers += beam(p - vec2(-0.5, 1.0), 0.0, 0.8);
  lasers += beam(p - vec2(0.5, 1.0), 2.0, 0.6);
  lasers += beam(p - vec2(0.0, 1.2), 4.0, 1.2);

  vec3 laserColor = mix(colorLaserA, colorLaserB, sin(uTime) * 0.5 + 0.5);

  // Floating sparkle particles
  float particles = 0.0;
  vec2 grid = floor(uv * 30.0 + vec2(0.0, uTime * 0.5));
  float h = hash(grid);
  if (h > 0.95) {
    float size = fract(h * 123.45) * 0.2;
    vec2 pos = fract(uv * 30.0 + vec2(0.0, uTime * 0.5)) - 0.5;
    particles = smoothstep(size, 0.0, length(pos)) *
        (0.5 + 0.5 * sin(uTime * 10.0 + h * 100.0));
  }

  vec3 confettiColor = mix(colorLaserB, colorSparkle, h);

  // Background glow
  float glow = 1.0 - length(p * 0.5);
  vec3 bg = mix(colorDark, colorGlow * 0.2, glow);

  vec3 finalColor = bg;
  finalColor += lasers * laserColor * 0.6;
  finalColor += particles * confettiColor * 0.8;

  // Pointer interaction glow
  vec2 mousePos = (uMouse * 2.0 - uResolution) / min(uResolution.x, uResolution.y);
  float mouseGlow = 1.0 - smoothstep(0.0, 0.5, length(p - mousePos));
  finalColor += mouseGlow * colorLaserA * 0.3;

  fragColor = vec4(finalColor, 1.0);
}
