-- play-once-more.lua
--
-- F9  -> Queue one extra play (stackable)
-- F10 -> Cancel queued plays

local extra_plays = 0

local function update_osd()
    if extra_plays == 0 then
        mp.osd_message("Extra plays cancelled")
    elseif extra_plays == 1 then
        mp.osd_message("Will play once more")
    else
        mp.osd_message("Will play " .. extra_plays .. " more times")
    end
end

mp.add_key_binding("ctrl+l", "queue-one-more-play", function()
    extra_plays = extra_plays + 1
    update_osd()
end)

mp.add_key_binding("ctrl+L", "cancel-extra-plays", function()
    extra_plays = 0
    update_osd()
end)

mp.register_event("end-file", function(e)
    if e.reason ~= "eof" or extra_plays == 0 then
        return
    end

    extra_plays = extra_plays - 1

    local index = mp.get_property_number("playlist-pos", 0)

    -- Schedule after end-file has finished.
    mp.add_timeout(0, function()
        mp.commandv("playlist-play-index", tostring(index))
    end)
end)
