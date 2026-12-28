-- Appended to /etc/snort/snort.lua
event_filter =
{
    { gid = 1, sid = 1000002, type = 'limit', track = 'by_src', count = 1, seconds = 60 },
    { gid = 1, sid = 1000003, type = 'limit', track = 'by_src', count = 1, seconds = 60 },
    { gid = 1, sid = 1000004, type = 'limit', track = 'by_src', count = 1, seconds = 60 }
}
