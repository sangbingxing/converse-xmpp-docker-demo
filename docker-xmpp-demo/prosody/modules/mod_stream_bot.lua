local st = require "util.stanza"
local timer = require "util.timer"

local bot_jid = "bot@chat.localhost"
local chat_state_ns = "http://jabber.org/protocol/chatstates"

local function split_stream_chunks(content, chunk_size)
    local result = {}
    local total = #content
    if total == 0 then
        return result
    end

    local i = 1
    while i <= total do
        local j = i + chunk_size - 1
        if j > total then
            j = total
        end
        table.insert(result, string.sub(content, i, j))
        i = i + chunk_size
    end
    return result
end

local function send_text(to_jid, body)
    module:send(st.message({ from = bot_jid, to = to_jid, type = "chat" }):tag("body"):text(body))
end

local function send_composing(to_jid)
    module:send(st.message({ from = bot_jid, to = to_jid, type = "chat" }):tag("composing", { xmlns = chat_state_ns }))
end

local function send_paused(to_jid)
    module:send(st.message({ from = bot_jid, to = to_jid, type = "chat" }):tag("paused", { xmlns = chat_state_ns }))
end

local function schedule_stream(to_jid, original_text)
    local full_reply = "Stream demo reply from bot. This response is sent chunk by chunk."
    local chunks = split_stream_chunks(full_reply, 10)

    send_composing(to_jid)

    local delay = 1.2
    for _, chunk in ipairs(chunks) do
        timer.add_task(delay, function ()
            send_text(to_jid, "[stream]" .. chunk)
        end)
        delay = delay + 0.45
    end

    timer.add_task(delay, function ()
        send_text(to_jid, "[stream_done]✅ 回复完成")
        send_paused(to_jid)
    end)
end

module:hook("message/bare", function (event)
    local stanza = event.stanza
    local body = stanza:get_child_text("body")
    if not body or body == "" then
        return
    end

    local from_jid = stanza.attr.from
    local to_jid = stanza.attr.to
    if not from_jid or not to_jid then
        return
    end

    local bare_to = string.match(to_jid, "^[^/]+")
    if bare_to ~= bot_jid then
        return
    end

    local bare_from = string.match(from_jid, "^[^/]+")
    if bare_from == bot_jid then
        return
    end

    schedule_stream(bare_from, body)
    return true
end, 200)
