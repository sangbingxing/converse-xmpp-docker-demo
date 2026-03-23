admins = {}
plugin_paths = { "/modules" }

local public_host = os.getenv("PUBLIC_HOST") or "localhost"
local public_port = os.getenv("PUBLIC_PORT") or "15280"

modules_enabled = {
    "roster";
    "saslauth";
    "tls";
    "disco";
    "private";
    "vcard4";
    "vcard_legacy";
    "version";
    "uptime";
    "time";
    "ping";
    "pep";
    "register";
    "mam";
    "carbons";
    "smacks";
    "csi_simple";
    "bosh";
    "websocket";
    "http_files";
}

modules_disabled = {
    "s2s";
}

allow_registration = false
c2s_require_encryption = false
s2s_require_encryption = false
consider_bosh_secure = false
authentication = "internal_plain"
c2s_mechanisms = { "PLAIN" }
allow_unencrypted_plain_auth = true
storage = "internal"
archive_expires_after = "7d"

http_ports = { 5280 }
http_interfaces = { "0.0.0.0" }
http_host = public_host

cross_domain_bosh = true
cross_domain_websocket = true

log = {
    info = "*console";
    error = "*console";
}

VirtualHost "chat.localhost"
    modules_enabled = {
        "stream_bot";
    }

Component "conference.chat.localhost" "muc"
    restrict_room_creation = false
    muc_room_locking = false
    muc_room_default_public = true

Component "upload.chat.localhost" "http_upload"
    http_external_url = "http://" .. public_host .. ":" .. public_port
    http_upload_file_size_limit = 10485760
