-- MANAVEIL - Paso 1: construye la Academia
-- Como usarlo: pegar TODO este texto en la Command Bar de Roblox Studio y pulsar Ctrl+Enter.
-- Se puede ejecutar varias veces: borra la Academia anterior y la vuelve a construir.

local Lighting = game:GetService("Lighting")
local rng = Random.new(7)

local C = {
	stone = Color3.fromRGB(196, 188, 224),
	stoneDark = Color3.fromRGB(150, 140, 190),
	roof = Color3.fromRGB(46, 42, 122),
	gold = Color3.fromRGB(245, 185, 33),
	cyan = Color3.fromRGB(53, 224, 240),
	wood = Color3.fromRGB(115, 78, 52),
	grass = Color3.fromRGB(84, 170, 72),
	lilac = Color3.fromRGB(190, 130, 230),
	lilacLight = Color3.fromRGB(215, 170, 245),
	violet = Color3.fromRGB(107, 63, 160),
	window = Color3.fromRGB(255, 214, 120),
	glass = Color3.fromRGB(120, 230, 220),
	blue = Color3.fromRGB(60, 70, 170),
	cloud = Color3.fromRGB(205, 190, 245),
}

-- Borrar la Academia anterior (si existe) y crear la nueva
local old = workspace:FindFirstChild("Academia")
if old then
	old:Destroy()
end
local root = Instance.new("Model")
root.Name = "Academia"
root.Parent = workspace

------------------------------------------------------------------
-- Herramientas para construir
------------------------------------------------------------------

local function box(parent, name, size, pos, color, material, o)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	if typeof(pos) == "CFrame" then
		p.CFrame = pos
	else
		p.Position = pos
	end
	if o then
		if o.Transparency then
			p.Transparency = o.Transparency
		end
		if o.CanCollide ~= nil then
			p.CanCollide = o.CanCollide
		end
	end
	p.Parent = parent
	return p
end

local function sub(parent, name)
	local m = Instance.new("Model")
	m.Name = name
	m.Parent = parent
	return m
end

local function label(part, text, offsetY)
	local bb = Instance.new("BillboardGui")
	bb.Name = "Letrero"
	bb.Adornee = part
	bb.Size = UDim2.fromOffset(170, 32)
	bb.StudsOffsetWorldSpace = Vector3.new(0, offsetY, 0)
	bb.MaxDistance = 110
	bb.AlwaysOnTop = false
	bb.Parent = part
	local tl = Instance.new("TextLabel")
	tl.Size = UDim2.fromScale(1, 1)
	tl.BackgroundTransparency = 1
	tl.Text = text
	tl.TextScaled = true
	tl.Font = Enum.Font.FredokaOne
	tl.TextColor3 = Color3.new(1, 1, 1)
	tl.TextStrokeTransparency = 0
	tl.TextStrokeColor3 = Color3.fromRGB(40, 20, 80)
	tl.Parent = bb
end

local function light(part, color, brightness, range)
	local l = Instance.new("PointLight")
	l.Color = color
	l.Brightness = brightness
	l.Range = range
	l.Parent = part
end

-- Techo escalonado de bloques (3 de alto por capa)
local function roof(parent, cx, baseY, cz, w, d, layers)
	for i = 1, layers do
		local f = 1 - (i - 1) * (0.75 / layers)
		box(parent, "Techo" .. i, Vector3.new(w * f + 2, 3, d * f + 2), Vector3.new(cx, baseY + 1.5 + (i - 1) * 3, cz), C.roof)
	end
end

-- Isla flotante: superficie arriba y rocas que se hacen mas chicas hacia abajo
local function island(parent, name, cx, cz, topY, w, d, topColor, topThickness)
	local m = sub(parent, name)
	box(m, "Superficie", Vector3.new(w, topThickness, d), Vector3.new(cx, topY - topThickness / 2, cz), topColor)
	for i = 1, 6 do
		local f = 1 - i * 0.14
		local col = C.stone
		if i % 2 == 0 then
			col = C.stoneDark
		end
		box(m, "Roca" .. i, Vector3.new(w * f, 7, d * f), Vector3.new(cx, topY - topThickness - 3.5 - (i - 1) * 7, cz), col)
	end
	return m
end

local function tree(parent, x, y, z, s)
	s = s or 1
	local m = sub(parent, "Arbol")
	box(m, "Tronco", Vector3.new(2 * s, 9 * s, 2 * s), Vector3.new(x, y + 4.5 * s, z), C.wood)
	box(m, "Copa1", Vector3.new(10 * s, 6 * s, 10 * s), Vector3.new(x, y + 11 * s, z), C.lilac)
	box(m, "Copa2", Vector3.new(7 * s, 5 * s, 7 * s), Vector3.new(x + s, y + 16 * s, z - s), C.lilacLight)
	box(m, "Copa3", Vector3.new(4 * s, 4 * s, 4 * s), Vector3.new(x - s, y + 20 * s, z + s), C.lilac)
end

local function lamp(parent, x, z)
	local m = sub(parent, "Farol")
	box(m, "Base", Vector3.new(2.4, 1, 2.4), Vector3.new(x, 0.5, z), C.gold)
	box(m, "Poste", Vector3.new(1, 9, 1), Vector3.new(x, 4.5, z), C.wood)
	local l = box(m, "Luz", Vector3.new(3, 3, 3), Vector3.new(x, 10.5, z), C.window, Enum.Material.Neon, { CanCollide = false })
	box(m, "Tapa", Vector3.new(4, 1, 4), Vector3.new(x, 12.5, z), C.gold)
	light(l, C.window, 1.2, 20)
end

local function house(parent, name, text, cx, cz, w, d, h)
	local m = sub(parent, name)
	local body = box(m, "Muros", Vector3.new(w, h, d), Vector3.new(cx, h / 2, cz), C.stone)
	local fz = cz + d / 2
	box(m, "Puerta", Vector3.new(6, 9, 1.2), Vector3.new(cx, 4.5, fz + 0.1), C.wood, nil, { CanCollide = false })
	box(m, "MarcoPuerta", Vector3.new(8, 1.5, 1.4), Vector3.new(cx, 9.7, fz + 0.1), C.gold, nil, { CanCollide = false })
	for _, dx in ipairs({ -w / 3, w / 3 }) do
		box(m, "Ventana", Vector3.new(4, 5, 0.8), Vector3.new(cx + dx, h * 0.6, fz + 0.1), C.window, Enum.Material.Neon, { CanCollide = false })
	end
	roof(m, cx, h, cz, w, d, 4)
	label(body, text, h / 2 + 14)
	return m
end

local function bridge(parent, cx, cz, len)
	local m = sub(parent, "Puente")
	box(m, "Tablas", Vector3.new(len, 1, 8), Vector3.new(cx, -0.5, cz), C.wood)
	for _, dz in ipairs({ -3.6, 3.6 }) do
		box(m, "Baranda", Vector3.new(len, 0.8, 0.8), Vector3.new(cx, 3, cz + dz), C.wood)
		for k = -1, 1 do
			box(m, "Poste", Vector3.new(0.9, 4, 0.9), Vector3.new(cx + k * (len / 2 - 1), 1.5, cz + dz), C.wood)
		end
	end
end

local function portal(parent, key, text, x, z, color, locked)
	local m = sub(parent, "Portal_" .. key)
	local c = color
	if locked then
		c = color:Lerp(Color3.new(0, 0, 0), 0.55)
	end
	box(m, "PilarIzq", Vector3.new(4, 16, 5), Vector3.new(x - 9, 8, z), C.stone)
	box(m, "PilarDer", Vector3.new(4, 16, 5), Vector3.new(x + 9, 8, z), C.stone)
	local lintel = box(m, "Dintel", Vector3.new(22, 4, 5), Vector3.new(x, 18, z), C.stone)
	box(m, "OroIzq", Vector3.new(5.5, 1.5, 6), Vector3.new(x - 9, 0.75, z), C.gold)
	box(m, "OroDer", Vector3.new(5.5, 1.5, 6), Vector3.new(x + 9, 0.75, z), C.gold)
	box(m, "Gema", Vector3.new(3, 3, 3), CFrame.new(x, 22.5, z) * CFrame.Angles(0, 0, math.rad(45)), c, Enum.Material.Neon, { CanCollide = false })
	local transparency = 0.35
	local brightness = 2.5
	if locked then
		transparency = 0.7
		brightness = 0.4
	end
	local s = box(m, "Superficie", Vector3.new(14, 16, 1), Vector3.new(x, 8, z), c, Enum.Material.Neon, { Transparency = transparency, CanCollide = false })
	light(s, c, brightness, 28)
	s:SetAttribute("Zona", key)
	s:SetAttribute("Bloqueado", locked)
	label(lintel, text, 7)
end

------------------------------------------------------------------
-- 1. La plaza (isla central)
------------------------------------------------------------------
-- La parte de arriba de la plaza queda a altura 0. Mide 200 x 180.
island(root, "IslaPlaza", 0, 0, 0, 200, 180, C.stone, 4)

-- Brujula dorada en el suelo
box(root, "BrujulaBase", Vector3.new(40, 0.3, 40), Vector3.new(0, 0.15, 0), C.violet, nil, { CanCollide = false })
box(root, "BrujulaEstrella1", Vector3.new(32, 0.3, 32), Vector3.new(0, 0.4, 0), C.gold, nil, { CanCollide = false })
box(root, "BrujulaEstrella2", Vector3.new(32, 0.3, 32), CFrame.new(0, 0.4, 0) * CFrame.Angles(0, math.rad(45), 0), C.gold, nil, { CanCollide = false })
box(root, "BrujulaCentro", Vector3.new(14, 0.3, 14), CFrame.new(0, 0.7, 0) * CFrame.Angles(0, math.rad(22.5), 0), C.violet, nil, { CanCollide = false })

-- Muro bajo al frente
box(root, "MuroFrente", Vector3.new(200, 4, 2), Vector3.new(0, 2, 89), C.stone)
for _, x in ipairs({ -98, -49, 0, 49, 98 }) do
	box(root, "PostePiedra", Vector3.new(4, 7, 4), Vector3.new(x, 3.5, 89), C.stoneDark)
	box(root, "PosteOro", Vector3.new(5, 1.5, 5), Vector3.new(x, 7.75, 89), C.gold)
end

------------------------------------------------------------------
-- 2. La Torre del Corazon
------------------------------------------------------------------
local tower = sub(root, "TorreDelCorazon")

-- Edificio grande detras de la torre
local hall = box(tower, "Salon", Vector3.new(90, 30, 26), Vector3.new(0, 15, -76), C.stone)
roof(tower, 0, 30, -76, 90, 26, 3)
for _, x in ipairs({ -30, -20, 20, 30 }) do
	box(tower, "VentanaSalon", Vector3.new(4, 6, 0.8), Vector3.new(x, 18, -62.8), C.window, Enum.Material.Neon, { CanCollide = false })
end

-- Torrecitas de las esquinas
for _, sx in ipairs({ -44, 44 }) do
	box(tower, "Torrecita", Vector3.new(14, 50, 14), Vector3.new(sx, 25, -70), C.stone)
	box(tower, "AroTorrecita", Vector3.new(15, 1.5, 15), Vector3.new(sx, 38, -70), C.gold)
	box(tower, "VentanaTorrecita", Vector3.new(3.5, 6, 0.8), Vector3.new(sx, 30, -62.8), C.window, Enum.Material.Neon, { CanCollide = false })
	roof(tower, sx, 50, -70, 14, 14, 4)
end

-- Base de la torre y escalones
box(tower, "Base", Vector3.new(50, 6, 24), Vector3.new(0, 3, -48), C.stoneDark)
box(tower, "Escalon3", Vector3.new(26, 6, 4), Vector3.new(0, 3, -34), C.stone)
box(tower, "Escalon2", Vector3.new(26, 4, 4), Vector3.new(0, 2, -30), C.stone)
box(tower, "Escalon1", Vector3.new(26, 2, 4), Vector3.new(0, 1, -26), C.stone)

-- Cuerpo de la torre (de y=6 a y=76)
local tbody = box(tower, "Cuerpo", Vector3.new(30, 70, 30), Vector3.new(0, 41, -56), C.stone)
box(tower, "AroOro1", Vector3.new(32, 1.5, 32), Vector3.new(0, 38, -56), C.gold)
box(tower, "AroOro2", Vector3.new(32, 1.5, 32), Vector3.new(0, 62, -56), C.gold)
box(tower, "Cima", Vector3.new(36, 3, 36), Vector3.new(0, 77.5, -56), C.stoneDark)
for _, mx in ipairs({ -15.5, 15.5 }) do
	for _, mz in ipairs({ -71.5, -40.5 }) do
		box(tower, "Almena", Vector3.new(5, 5, 5), Vector3.new(mx, 81.5, mz), C.stone)
	end
end

-- Ventanas, puerta y banderas del frente
for _, wy in ipairs({ 26, 44, 56, 68 }) do
	for _, wx in ipairs({ -7, 7 }) do
		box(tower, "VentanaTorre", Vector3.new(4, 7, 0.8), Vector3.new(wx, wy, -40.8), C.window, Enum.Material.Neon, { CanCollide = false })
	end
end
box(tower, "MarcoPuerta", Vector3.new(11, 17, 1.2), Vector3.new(0, 14.5, -40.7), C.gold, nil, { CanCollide = false })
box(tower, "Puerta", Vector3.new(9, 15, 1.5), Vector3.new(0, 13.5, -40.5), C.wood, nil, { CanCollide = false })
for _, bx in ipairs({ -13, 13 }) do
	box(tower, "Bandera", Vector3.new(5, 18, 0.6), Vector3.new(bx, 24, -40.6), C.violet, nil, { CanCollide = false })
	box(tower, "EstrellaBandera", Vector3.new(2.6, 2.6, 0.8), CFrame.new(bx, 28, -40.4) * CFrame.Angles(0, 0, math.rad(45)), C.gold, Enum.Material.Neon, { CanCollide = false })
end
label(tbody, "Torre del Corazón", 44)

-- El Corazon de Mana: cristal flotante
local heart = sub(tower, "CorazonDeMana")
local g1 = box(heart, "Cristal1", Vector3.new(12, 22, 12), CFrame.new(0, 98, -56) * CFrame.Angles(0, math.rad(45), 0), C.cyan, Enum.Material.Neon, { Transparency = 0.25, CanCollide = false })
box(heart, "Cristal2", Vector3.new(12, 22, 12), CFrame.new(0, 98, -56) * CFrame.Angles(math.rad(45), math.rad(45), 0), C.cyan, Enum.Material.Neon, { Transparency = 0.25, CanCollide = false })
light(g1, C.cyan, 3, 70)
local sparkle = Instance.new("ParticleEmitter")
sparkle.Color = ColorSequence.new(C.cyan)
sparkle.Rate = 12
sparkle.Lifetime = NumberRange.new(2, 4)
sparkle.Speed = NumberRange.new(2, 5)
sparkle.SpreadAngle = Vector2.new(180, 180)
sparkle.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.2), NumberSequenceKeypoint.new(1, 0) })
sparkle.LightEmission = 1
sparkle.Parent = g1

-- Script que hace flotar el cristal (se activa al darle Play)
local okScript = pcall(function()
	local s = Instance.new("Script")
	s.Name = "FlotarCristal"
	s.Source = [[
local TweenService = game:GetService("TweenService")
local info = TweenInfo.new(2.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
for _, part in ipairs(script.Parent:GetChildren()) do
	if part:IsA("BasePart") then
		TweenService:Create(part, info, { Position = part.Position + Vector3.new(0, 3, 0) }):Play()
	end
end
]]
	s.Parent = heart
end)
if not okScript then
	warn("No se pudo crear el script del cristal flotante. El cristal quedara quieto; no es grave.")
end

------------------------------------------------------------------
-- 3. Los 5 portales (solo el verde esta abierto)
------------------------------------------------------------------
local portales = sub(root, "Portales")
portal(portales, "Bosque", "Bosque Sombrío", -60, 22, Color3.fromRGB(46, 230, 107), false)
portal(portales, "Cavernas", "Cavernas de Cristal", -30, 22, Color3.fromRGB(47, 123, 255), true)
portal(portales, "Pantano", "Pantano de Brumas", 0, 22, Color3.fromRGB(168, 75, 255), true)
portal(portales, "Ruinas", "Ruinas del Cielo", 30, 22, Color3.fromRGB(242, 242, 255), true)
portal(portales, "Volcan", "Volcán Eterno", 60, 22, Color3.fromRGB(255, 61, 77), true)

------------------------------------------------------------------
-- 4. Edificios de la plaza
------------------------------------------------------------------
house(root, "TallerDeVaritas", "Taller de Varitas", -62, -40, 30, 24, 16)
house(root, "Biblioteca", "Biblioteca", 62, -40, 30, 24, 16)

-- Boutique (puesto con toldo)
local boutique = sub(root, "Boutique")
for _, dx in ipairs({ -6, 6 }) do
	box(boutique, "Poste", Vector3.new(1.2, 10, 1.2), Vector3.new(-70 + dx, 5, 41), C.wood)
	box(boutique, "Poste", Vector3.new(1.2, 10, 1.2), Vector3.new(-70 + dx, 5, 49), C.wood)
end
local toldo = box(boutique, "Toldo", Vector3.new(15, 1.5, 11), Vector3.new(-70, 10.5, 45), C.violet)
box(boutique, "ToldoOro", Vector3.new(15, 0.8, 11), Vector3.new(-70, 11.5, 45), C.gold)
box(boutique, "Mostrador", Vector3.new(12, 3.5, 3), Vector3.new(-70, 1.75, 47), C.wood)
label(toldo, "Boutique", 7)

-- Espejo de Especies
local espejo = sub(root, "EspejoDeEspecies")
local marco = box(espejo, "Marco", Vector3.new(11, 17, 2), Vector3.new(70, 8.5, 45), C.gold)
box(espejo, "Cristal", Vector3.new(8.5, 14.5, 1), Vector3.new(70, 8.5, 46.2), C.cyan, Enum.Material.Glass, { Transparency = 0.35 })
label(marco, "Espejo de Especies", 13)

------------------------------------------------------------------
-- 5. Islas con puentes
------------------------------------------------------------------
-- Isla izquierda: Observatorio
island(root, "IslaObservatorio", -150, -20, 0, 60, 60, C.grass, 3)
bridge(root, -110, -20, 20)
local obs = sub(root, "Observatorio")
local obody = box(obs, "Base", Vector3.new(22, 12, 22), Vector3.new(-150, 6, -20), C.stone)
for i = 0, 3 do
	box(obs, "Cupula" .. i, Vector3.new(22 - i * 4, 3, 22 - i * 4), Vector3.new(-150, 13.5 + i * 3, -20), C.blue)
end
box(obs, "AnilloOro", Vector3.new(23, 1, 23), Vector3.new(-150, 12.5, -20), C.gold)
local tube = box(obs, "Telescopio", Vector3.new(16, 3, 3), CFrame.new(-147, 18, -8) * CFrame.Angles(0, 0, math.rad(35)), C.gold, nil, { CanCollide = false })
tube.Shape = Enum.PartType.Cylinder
box(obs, "Puerta", Vector3.new(6, 8, 1.2), Vector3.new(-150, 4, -8.9), C.wood, nil, { CanCollide = false })
label(obody, "Observatorio", 24)
box(root, "CascadaIzq", Vector3.new(2, 45, 8), Vector3.new(-181, -22, -20), C.cyan, Enum.Material.Neon, { Transparency = 0.45, CanCollide = false })
tree(root, -170, 0, -45, 1)
tree(root, -135, 0, -45, 0.9)
tree(root, -170, 0, 6, 1)

-- Isla derecha: Invernadero
island(root, "IslaInvernadero", 150, -20, 0, 60, 60, C.grass, 3)
bridge(root, 110, -20, 20)
local inv = sub(root, "Invernadero")
local vidrio = box(inv, "Vidrio", Vector3.new(26, 14, 26), Vector3.new(150, 7, -20), C.glass, Enum.Material.Glass, { Transparency = 0.55 })
for _, dx in ipairs({ -13, 13 }) do
	for _, dz in ipairs({ -13, 13 }) do
		box(inv, "Columna", Vector3.new(1.6, 14, 1.6), Vector3.new(150 + dx, 7, -20 + dz), C.gold)
	end
end
for i = 0, 2 do
	box(inv, "Techo" .. i, Vector3.new(26 - i * 8, 2, 26 - i * 8), Vector3.new(150, 15 + i * 2, -20), C.glass, Enum.Material.Glass, { Transparency = 0.5 })
end
for i = 1, 9 do
	local ph = rng:NextInteger(2, 5)
	local pc = C.grass
	if i % 2 == 0 then
		pc = C.lilac
	end
	box(inv, "Planta", Vector3.new(3, ph, 3), Vector3.new(150 + rng:NextInteger(-9, 9), ph / 2, -20 + rng:NextInteger(-9, 9)), pc, nil, { CanCollide = false })
end
label(vidrio, "Invernadero", 16)
box(root, "CascadaDer", Vector3.new(2, 45, 8), Vector3.new(181, -22, -20), C.cyan, Enum.Material.Neon, { Transparency = 0.45, CanCollide = false })
tree(root, 170, 0, -45, 1)
tree(root, 135, 0, -45, 0.9)
tree(root, 170, 0, 6, 1)

-- Islas lejanas (decoracion)
island(root, "IslaLejana1", -70, -190, 30, 40, 40, C.grass, 3)
tree(root, -78, 30, -190, 0.8)
tree(root, -62, 30, -185, 0.7)
island(root, "IslaLejana2", 85, -205, 45, 50, 40, C.grass, 3)
tree(root, 78, 45, -205, 0.8)
tree(root, 95, 45, -200, 0.9)

------------------------------------------------------------------
-- 6. Arboles, faroles y nubes
------------------------------------------------------------------
local decor = sub(root, "Decoracion")
for _, p in ipairs({ { -88, 70 }, { 88, 70 }, { -88, 30 }, { 88, 30 }, { -76, -70 }, { 76, -70 } }) do
	tree(decor, p[1], 0, p[2], 1)
end
for _, p in ipairs({ { -90, 85 }, { 90, 85 }, { -45, 85 }, { 45, 85 }, { -90, 45 }, { 90, 45 }, { -17, -24 }, { 17, -24 }, { -90, 0 }, { 90, 0 } }) do
	lamp(decor, p[1], p[2])
end

local nubes = sub(root, "Nubes")
for i = 1, 26 do
	box(nubes, "Nube", Vector3.new(rng:NextInteger(60, 140), rng:NextInteger(8, 16), rng:NextInteger(60, 140)),
		Vector3.new(rng:NextInteger(-450, 450), rng:NextInteger(-130, -70), rng:NextInteger(-450, 450)),
		C.cloud, nil, { Transparency = 0.15, CanCollide = false })
end

------------------------------------------------------------------
-- 7. Punto de aparicion de los jugadores
------------------------------------------------------------------
-- Quitar el suelo de la plantilla (Baseplate y terreno) para que la Academia flote
local baseplate = workspace:FindFirstChild("Baseplate")
if baseplate then
	baseplate:Destroy()
end
workspace.Terrain:Clear()

for _, c in ipairs(workspace:GetChildren()) do
	if c:IsA("SpawnLocation") then
		c:Destroy()
	end
end
local sp = Instance.new("SpawnLocation")
sp.Name = "SpawnPlaza"
sp.Size = Vector3.new(14, 1, 14)
sp.Position = Vector3.new(0, 0.5, 62)
sp.Anchored = true
sp.Neutral = true
sp.Duration = 0
sp.Color = C.gold
sp.Transparency = 0.6
sp.TopSurface = Enum.SurfaceType.Smooth
sp.Parent = workspace

------------------------------------------------------------------
-- 8. Iluminacion: atardecer morado
------------------------------------------------------------------
Lighting.ClockTime = 17.6
Lighting.Brightness = 3
Lighting.ExposureCompensation = 0.4
Lighting.Ambient = Color3.fromRGB(130, 110, 180)
Lighting.OutdoorAmbient = Color3.fromRGB(165, 140, 215)
pcall(function()
	Lighting.Technology = Enum.Technology.Future
end)
pcall(function()
	workspace.FallenPartsDestroyHeight = -200
end)

local atm = Lighting:FindFirstChildOfClass("Atmosphere")
if not atm then
	atm = Instance.new("Atmosphere")
	atm.Parent = Lighting
end
atm.Density = 0.15
atm.Offset = 0.25
atm.Color = Color3.fromRGB(170, 130, 220)
atm.Decay = Color3.fromRGB(255, 150, 170)
atm.Glare = 0.3
atm.Haze = 0.6

local sky = Lighting:FindFirstChildOfClass("Sky")
if not sky then
	sky = Instance.new("Sky")
	sky.Parent = Lighting
end
sky.StarCount = 4000

local bloom = Lighting:FindFirstChild("ManaveilBloom")
if not bloom then
	bloom = Instance.new("BloomEffect")
	bloom.Name = "ManaveilBloom"
	bloom.Parent = Lighting
end
bloom.Intensity = 0.5
bloom.Size = 28
bloom.Threshold = 0.95

local cc = Lighting:FindFirstChild("ManaveilColor")
if not cc then
	cc = Instance.new("ColorCorrectionEffect")
	cc.Name = "ManaveilColor"
	cc.Parent = Lighting
end
cc.Saturation = 0.15
cc.Contrast = 0.1
cc.TintColor = Color3.fromRGB(240, 225, 255)

-- Poner la camara del editor mirando a la Academia
pcall(function()
	workspace.CurrentCamera.CFrame = CFrame.lookAt(Vector3.new(0, 75, 175), Vector3.new(0, 35, -30))
end)

print("Manaveil: Academia construida. Partes creadas: " .. #root:GetDescendants())
