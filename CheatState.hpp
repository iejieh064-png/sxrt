#pragma once

namespace CheatState {

// Visual ESP
extern bool show_visual;
extern bool show_lines;
extern bool show_boxes;
extern bool show_skeleton;
extern bool show_skeleton_lines;
extern bool show_health;
extern bool show_nickname;
extern bool show_distance_tag;
extern bool show_bot_tag;
extern bool show_offscreen_arrows;

// Misc
extern bool stream_mode;
extern bool enable_r6x9;

// Aimbot / assist
extern bool enable_assist;
extern bool enable_fov_circle;
extern bool enable_silent_aim;
extern bool silent_aim_fov_check;

// Game mods
extern bool enable_unbind;
extern bool enable_nick_spoof;

// ESP extras
extern bool show_weapon_names;

// Ray (always-on logic handled in code)
extern bool enable_ray_color;

// Mini-map
extern bool show_radar;

// Direction warning
extern bool show_direction_warning;

// Former file-statics moved from k.mm global scope
extern bool  g_aim_master;
extern int   g_aim_type;
extern int   g_aim_vis_only;
extern float g_radarOffsetX;
extern float g_radarOffsetY;
extern bool  g_radarLocked;

// Paging
extern int currentPage;
extern int line_mode;

// Aimbot settings
extern int aim_target;
extern int assist_target_bone;
extern int aim_location;
extern int assist_trigger;
extern int assist_fov_mode;

// Floats
extern float assist_smoothness;
extern float max_distance;
extern float distanceValue;
extern float fov_radius;
extern float speed_multiplier;

}
