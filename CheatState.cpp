#include "CheatState.hpp"

namespace CheatState {

// Visual ESP
bool show_visual        = false;
bool show_lines         = false;
bool show_boxes         = false;
bool show_skeleton      = false;
bool show_skeleton_lines = false;
bool show_health        = false;
bool show_nickname      = false;
bool show_distance_tag  = false;
bool show_bot_tag       = false;
bool show_offscreen_arrows = false;

// Misc
bool stream_mode        = false;
bool enable_r6x9        = false;

// Aimbot / assist
bool enable_assist      = false;
bool enable_fov_circle  = false;
bool enable_silent_aim  = false;
bool silent_aim_fov_check = false;

// Game mods
bool enable_unbind      = false;
bool enable_nick_spoof  = false;

// ESP extras
bool show_weapon_names  = false;

// Ray (always-on logic handled in code)
bool enable_ray_color   = false;

// Mini-map
bool show_radar         = false;

// Direction warning
bool show_direction_warning = false;

// Former file-statics moved from k.mm global scope
bool  g_aim_master      = false;
int   g_aim_type        = 0;
int   g_aim_vis_only    = 0;
float g_radarOffsetX    = 10.0f;
float g_radarOffsetY    = -1.0f;
bool  g_radarLocked     = false;

// Paging
int currentPage         = 0;
int line_mode           = 0;

// Aimbot settings
int aim_target          = 0;
int assist_target_bone  = 0;
int aim_location        = 0;
int assist_trigger      = 0;
int assist_fov_mode     = 0;

// Floats
float assist_smoothness = 0.47f;
float max_distance      = 200.0f;
float distanceValue     = 250.0f;
float fov_radius        = 60.0f;
float speed_multiplier  = 1.3f;

}
