-- sxrt.lua — Menu loader for sxrt_config
-- Target: Android, CODM, Lua 5.1 / LuaJIT 2.1 (GG / injector loader)
-- Entry: hidden button top-left, draggable menu titled "sxrt"

local sxrt_config = {
    general  = { auto_aim = true, aim_assist = "On", no_recoil = true,
                 no_magnetism = true, infinite_ammo = false, infinite_grenades = true },
    movement = { fly_mode = true, high_jump = true, speed_x = 2.0,
                 speed_y = 2.0, wall_hack = true },
    visuals  = { esp = true, skeleton_esp = true, name_esp = true,
                 box_esp = true, health_bar = true, tracer = true },
    gameplay = { one_shot_kill = true, headshot_only = true, auto_headshot = true,
                 instant_reload = true, fast_loot = true },
    settings = { menu_color = "Red", menu_transparency = 100, keybind = "Shift" }
}

-- ---------- GUI (GG / ImGui-like shim) ----------
local UI = (rawget(_G, "gg") and "gg") or (rawget(_G, "imgui") and "imgui") or "noop"

local function log(...) print("[sxrt]", ...) end

-- إعدادات الشاشة
local screen_w, screen_h = 1080, 2400
if gg and gg.getTargetInfo then
    local ti = gg.getTargetInfo()
    if ti and ti.x64 then screen_w, screen_h = 1080, 2400 end
end

-- زر مخفي أعلى يسار (8x8 بكسل) — غير مرئي بصريًا
local HOTSPOT = { x = 12, y = 48, w = 8, h = 8 }

-- نافذة القائمة
local WIN = {
    title      = "sxrt",
    x          = 80,  y = 200,
    w          = 520, h = 900,
    dragging   = false,
    drag_dx    = 0,
    drag_dy    = 0,
    visible    = false,
    scroll     = 0,
    accent     = { 220, 40, 40 }
}

local function clamp(v, lo, hi) return math.max(lo, math.min(hi, v)) end

local function pt_in(px, py, r)
    return px >= r.x and px <= r.x + r.w and py >= r.y and py <= r.y + r.h
end

-- ---------- رسم بديل (بدون محقن حقيقي) ----------
local function draw_rect(x, y, w, h, color)
    if UI == "gg" and gg.draw then
        gg.draw.rect(x, y, w, h, color)
    elseif UI == "imgui" then
        imgui.drawRect(x, y, x + w, y + h, color)
    end
end

local function draw_text(x, y, txt, color)
    if UI == "gg" and gg.draw then
        gg.draw.text(txt, x, y, color)
    elseif UI == "imgui" then
        imgui.drawText(txt, x, y, color)
    end
end

-- ---------- منطق القائمة ----------
local rows = {}
local function build_rows()
    rows = {}
    for sec, tbl in pairs(sxrt_config) do
        rows[#rows + 1] = { kind = "header", label = sec }
        for k, v in pairs(tbl) do
            rows[#rows + 1] = { kind = "item", section = sec, key = k, value = v }
        end
    end
end
build_rows()

local ROW_H = 44

local function render_menu()
    if not WIN.visible then return end
    local x, y, w, h = WIN.x, WIN.y, WIN.w, WIN.h
    local a = WIN.accent

    -- خلفية
    draw_rect(x, y, w, h, { 20, 20, 20, 220 })
    -- شريط العنوان
    draw_rect(x, y, w, 56, { a[1], a[2], a[3], 240 })
    draw_text(x + 14, y + 16, WIN.title, { 255, 255, 255, 255 })

    -- المحتوى مع تمرير
    local cy = y + 64 - WIN.scroll
    local clip_top, clip_bot = y + 64, y + h - 8
    for i = 1, #rows do
        local r = rows[i]
        local ry = cy + (i - 1) * ROW_H
        if ry >= clip_top - ROW_H and ry <= clip_bot then
            if r.kind == "header" then
                draw_rect(x + 6, ry, w - 12, ROW_H - 4, { 45, 45, 45, 220 })
                draw_text(x + 16, ry + 12, r.label, { 255, 210, 90, 255 })
            else
                local val = r.value
                local vs = (type(val) == "boolean") and (val and "ON" or "OFF")
                           or (type(val) == "string") and val
                           or tostring(val)
                draw_text(x + 16, ry + 12, r.key .. " = " .. vs, { 220, 220, 220, 255 })
            end
        end
    end
end

-- ---------- الإدخال ----------
local last_touch_down = false
local last_x, last_y = 0, 0
local move_accum = 0

local function on_touch(down, px, py)
    if down and not last_touch_down then
        -- ضغط على الزر المخفي
        if pt_in(px, py, HOTSPOT) then
            WIN.visible = not WIN.visible
            if WIN.visible then
                WIN.x = clamp(HOTSPOT.x + 24, 0, screen_w - WIN.w)
                WIN.y = clamp(HOTSPOT.y, 0, screen_h - WIN.h)
            end
            return
        end
        -- سحب من شريط العنوان
        if WIN.visible and pt_in(px, py, { x = WIN.x, y = WIN.y, w = WIN.w, h = 56 }) then
            WIN.dragging = true
            WIN.drag_dx = px - WIN.x
            WIN.drag_dy = py - WIN.y
            return
        end
    end

    if down and WIN.dragging then
        WIN.x = clamp(px - WIN.drag_dx, 0, screen_w - WIN.w)
        WIN.y = clamp(py - WIN.drag_dy, 0, screen_h - WIN.h)
    end

    if not down then
        WIN.dragging = false
    end
    last_touch_down = down
end

-- ---------- حلقة رئيسية ----------
local function loop()
    if UI == "gg" and gg.getTouch then
        local t = gg.getTouch()
        on_touch(t.down, t.x, t.y)
    end
    render_menu()
    if gg and gg.sleep then gg.sleep(16) end
end

-- ---------- ربط أزرار المفاتيح (اختياري) ----------
local function toggle() WIN.visible = not WIN.visible end

-- تصدير
_G.sxrt = {
    config = sxrt_config,
    show = function() WIN.visible = true end,
    hide = function() WIN.visible = false end,
    toggle = toggle,
    on_touch = on_touch,
    loop = loop,
    window = WIN,
    hotspot = HOTSPOT
}

log("loaded. hotspot=top-left 8x8. tap it to open sxrt menu")
log("drag title bar to move.")

if type(gg) == "table" and gg.setVisible then
    gg.setVisible(false)
end

return _G.sxrt
