-- Permette di andare a capo dentro identificatori lunghi (percorsi, nomi di
-- dominio, variabili) che altrimenti uscirebbero dal margine.
-- Nel carattere monospaziato: dopo . / : = - , _ \
-- In qualunque carattere: dopo _ e \
local GLYPH = node.id("glyph")
local mono_chars = {[0x2E]=true, [0x2F]=true, [0x3A]=true, [0x3D]=true,
                    [0x2D]=true, [0x2C]=true, [0x5F]=true, [0x5C]=true}
local any_chars  = {[0x5F]=true, [0x5C]=true}
local is_mono = {}

local function mono(fid)
  local v = is_mono[fid]
  if v == nil then
    local f = font.getfont(fid)
    local name = f and ((f.filename or "") .. (f.name or "")) or ""
    v = name:find("DejaVuSansMono") ~= nil
    is_mono[fid] = v
  end
  return v
end

luatexbase.add_to_callback("pre_linebreak_filter", function(head)
  for n in node.traverse_id(GLYPH, head) do
    local nx = n.next
    if nx and nx.id == GLYPH then
      local c = n.char
      if any_chars[c] or (mono_chars[c] and mono(n.font)) then
        local p = node.new("penalty")
        p.penalty = 100
        head = node.insert_after(head, n, p)
      end
    end
  end
  return head
end, "a-capo-identificatori")
