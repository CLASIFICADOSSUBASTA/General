-- MANAVEIL - Paso 3: detalles y materiales de la Academia (acercarla al arte)
-- Como usarlo: primero debe existir la Academia (Script 1). Pegar TODO en la Command Bar y pulsar Ctrl+Enter.
-- Se puede ejecutar varias veces. Para volver al aspecto anterior, ejecutar otra vez el Script 1.

local Lighting = game:GetService("Lighting")
local rng = Random.new(21)

local academia = workspace:FindFirstChild("Academia")
if not academia then
	error("Primero ejecuta el Script 1 (ConstruirAcademia).")
end

local old = academia:FindFirstChild("Detalles")
if old then
	old:Destroy()
end
local det = Instance.new("Model")
det.Name = "Detalles"
det.Parent = academia

local C = {
	stone = Color3.fromRGB(196, 188, 224),
	stoneDark = Color3.fromRGB(150, 140, 190),
	roof = Color3.fromRGB(46, 42, 122),
	gold = Color3.fromRGB(245, 185, 33),
	wood = Color3.fromRGB(115, 78, 52),
	grass = Color3.fromRGB(84, 170, 72),
	violet = Color3.fromRGB(107, 63, 160),
	window = Color3.fromRGB(255, 214, 120),
	pine = Color3.fromRGB(50, 130, 70),
}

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

local function igual(a, b)
	return math.abs(a.R - b.R) < 0.01 and math.abs(a.G - b.G) < 0.01 and math.abs(a.B - b.B) < 0.01
end

------------------------------------------------------------------
-- 1. Materiales con textura (piedra, ladrillo, madera, pasto, techos)
------------------------------------------------------------------
local cambiados = 0
for _, p in ipairs(academia:GetDescendants()) do
	if p:IsA("BasePart") and p.Material == Enum.Material.SmoothPlastic then
		local m = nil
		if p.Name == "Superficie" and p.Parent and p.Parent.Name == "IslaPlaza" then
			m = Enum.Material.Slate
		elseif p.Name == "Superficie" and igual(p.Color, C.grass) then
			m = Enum.Material.Grass
		elseif string.sub(p.Name, 1, 4) == "Roca" then
			m = Enum.Material.Rock
		elseif string.sub(p.Name, 1, 5) == "Techo" and igual(p.Color, C.roof) then
			m = Enum.Material.Slate
		elseif igual(p.Color, C.stone) or igual(p.Color, C.stoneDark) then
			m = Enum.Material.Brick
		elseif igual(p.Color, C.wood) then
			m = Enum.Material.WoodPlanks
		end
		if m then
			p.Material = m
			cambiados = cambiados + 1
		end
	end
end

------------------------------------------------------------------
-- 2. Baldosas en la plaza (dos tonos, como en el arte)
------------------------------------------------------------------
for ix = 0, 9 do
	for iz = 0, 8 do
		if (ix + iz) % 2 == 0 then
			box(det, "Baldosa", Vector3.new(20, 0.1, 20), Vector3.new(-90 + ix * 20, 0.05, -80 + iz * 20), Color3.fromRGB(172, 162, 208), Enum.Material.Slate, { CanCollide = false })
		end
	end
end

------------------------------------------------------------------
-- 3. Base de piedra y circulo de runas delante de cada portal
------------------------------------------------------------------
local portales = {
	{ -60, Color3.fromRGB(46, 230, 107), false },
	{ -30, Color3.fromRGB(47, 123, 255), true },
	{ 0, Color3.fromRGB(168, 75, 255), true },
	{ 30, Color3.fromRGB(242, 242, 255), true },
	{ 60, Color3.fromRGB(255, 61, 77), true },
}
for _, d in ipairs(portales) do
	local x, color, bloqueado = d[1], d[2], d[3]
	if bloqueado then
		color = color:Lerp(Color3.new(0, 0, 0), 0.5)
	end
	box(det, "BasePortal", Vector3.new(24, 1.2, 9), Vector3.new(x, 0.6, 22), C.stoneDark, Enum.Material.Brick)
	box(det, "BordeOroPortal", Vector3.new(25, 0.4, 10), Vector3.new(x, 0.2, 22), C.gold, nil, { CanCollide = false })
	local transp = 0.35
	if bloqueado then
		transp = 0.7
	end
	box(det, "CirculoRunas", Vector3.new(12, 0.15, 12), CFrame.new(x, 0.3, 32) * CFrame.Angles(0, math.rad(45), 0), color, Enum.Material.Neon, { Transparency = transp, CanCollide = false })
	box(det, "CirculoRunas2", Vector3.new(12, 0.15, 12), CFrame.new(x, 0.3, 32), color, Enum.Material.Neon, { Transparency = transp, CanCollide = false })
end

------------------------------------------------------------------
-- 4. Banderas en las torrecitas
------------------------------------------------------------------
for _, sx in ipairs({ -44, 44 }) do
	box(det, "AstaBandera", Vector3.new(0.6, 10, 0.6), Vector3.new(sx, 67, -70), C.gold)
	box(det, "Bandera", Vector3.new(6, 3.5, 0.4), Vector3.new(sx + 3.4, 70, -70), C.violet, nil, { CanCollide = false })
	box(det, "EstrellaBandera", Vector3.new(1.6, 1.6, 0.5), CFrame.new(sx + 3.4, 70, -70) * CFrame.Angles(0, 0, math.rad(45)), C.gold, Enum.Material.Neon, { CanCollide = false })
end

------------------------------------------------------------------
-- 5. Bancas y pinos
------------------------------------------------------------------
local function banca(x, z)
	local m = Instance.new("Model")
	m.Name = "Banca"
	m.Parent = det
	box(m, "Asiento", Vector3.new(7, 0.8, 2.2), Vector3.new(x, 2.2, z), C.wood, Enum.Material.WoodPlanks)
	box(m, "Respaldo", Vector3.new(7, 1.8, 0.6), Vector3.new(x, 3.4, z + 1.1), C.wood, Enum.Material.WoodPlanks)
	for _, dx in ipairs({ -2.8, 2.8 }) do
		box(m, "Pata", Vector3.new(0.8, 2, 1.8), Vector3.new(x + dx, 1, z), C.gold)
	end
end
for _, p in ipairs({ { -40, 62 }, { 40, 62 }, { -78, 12 }, { 78, 12 } }) do
	banca(p[1], p[2])
end

local function pino(x, y, z, s)
	local m = Instance.new("Model")
	m.Name = "Pino"
	m.Parent = det
	box(m, "Tronco", Vector3.new(1.6 * s, 5 * s, 1.6 * s), Vector3.new(x, y + 2.5 * s, z), C.wood, Enum.Material.WoodPlanks)
	box(m, "Capa1", Vector3.new(8 * s, 3 * s, 8 * s), Vector3.new(x, y + 6.5 * s, z), C.pine)
	box(m, "Capa2", Vector3.new(6 * s, 3 * s, 6 * s), Vector3.new(x, y + 9.5 * s, z), C.pine)
	box(m, "Capa3", Vector3.new(4 * s, 3 * s, 4 * s), Vector3.new(x, y + 12.5 * s, z), C.pine)
	box(m, "Capa4", Vector3.new(2 * s, 3 * s, 2 * s), Vector3.new(x, y + 15.5 * s, z), C.pine)
end
for _, p in ipairs({ { -172, -26 }, { -128, -46 }, { 172, -26 }, { 128, -46 }, { -92, -30 }, { 92, -30 } }) do
	pino(p[1], 0, p[2], 1)
end

------------------------------------------------------------------
-- 6. Luciernagas sobre la plaza y faroles flotantes en el cielo
------------------------------------------------------------------
local nube = box(det, "Luciernagas", Vector3.new(200, 24, 180), Vector3.new(0, 12, 0), Color3.new(1, 1, 1), nil, { Transparency = 1, CanCollide = false })
local brillo = Instance.new("ParticleEmitter")
brillo.Color = ColorSequence.new(Color3.fromRGB(255, 225, 130))
brillo.Rate = 25
brillo.Lifetime = NumberRange.new(4, 7)
brillo.Speed = NumberRange.new(0.3, 1)
brillo.SpreadAngle = Vector2.new(180, 180)
brillo.LightEmission = 1
brillo.Size = NumberSequence.new(0.35)
brillo.Transparency = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.2, 0.1),
	NumberSequenceKeypoint.new(0.8, 0.1),
	NumberSequenceKeypoint.new(1, 1),
})
brillo.Parent = nube

for i = 1, 16 do
	local sx = rng:NextInteger(40, 130)
	if i % 2 == 0 then
		sx = -sx
	end
	local l = box(det, "FarolFlotante", Vector3.new(2.2, 3, 2.2), Vector3.new(sx, rng:NextInteger(25, 85), rng:NextInteger(-100, 40)), C.window, Enum.Material.Neon, { CanCollide = false })
	local luz = Instance.new("PointLight")
	luz.Color = C.window
	luz.Brightness = 1
	luz.Range = 15
	luz.Parent = l
end

------------------------------------------------------------------
-- 7. Efectos de luz extra
------------------------------------------------------------------
local function efecto(clase, nombre)
	local e = Lighting:FindFirstChild(nombre)
	if not e then
		e = Instance.new(clase)
		e.Name = nombre
		e.Parent = Lighting
	end
	return e
end
local rayos = efecto("SunRaysEffect", "ManaveilRayos")
rayos.Intensity = 0.12
rayos.Spread = 0.6
local prof = efecto("DepthOfFieldEffect", "ManaveilProfundidad")
prof.FarIntensity = 0.15
prof.NearIntensity = 0
prof.FocusDistance = 90
prof.InFocusRadius = 120
pcall(function()
	Lighting.ShadowSoftness = 0.25
end)

print("Manaveil: detalles agregados. Materiales cambiados: " .. cambiados .. ". Piezas nuevas: " .. #det:GetDescendants())
