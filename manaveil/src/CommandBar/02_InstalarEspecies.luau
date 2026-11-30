-- MANAVEIL - Paso 2: instala la seleccion de especie
-- Como usarlo: pegar TODO este texto en la Command Bar de Roblox Studio y pulsar Ctrl+Enter.
-- Crea solos: 2 RemoteEvents, 1 Script en ServerScriptService y 1 LocalScript en StarterPlayerScripts.
-- Se puede ejecutar varias veces: reemplaza la version anterior.

local RS = game:GetService("ReplicatedStorage")
local SSS = game:GetService("ServerScriptService")
local SPS = game:GetService("StarterPlayer"):FindFirstChild("StarterPlayerScripts")

local SERVIDOR = [==[
-- MANAVEIL - Especies (lado del servidor)
-- Pone orejas, colas, alas, cuernos, etc. al personaje segun la especie elegida.
-- Escucha la eleccion del jugador y el boton "Cambiar de especie" del Espejo.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local elegir = ReplicatedStorage:WaitForChild("ElegirEspecie")
local mostrar = ReplicatedStorage:WaitForChild("MostrarSeleccion")

local INDIGO = Color3.fromRGB(46, 42, 122)
local ORO = Color3.fromRGB(245, 185, 33)

local ESPECIES = { "Humano", "Lunar", "Ember", "Fae", "Umbra" }

local function esEspecie(nombre)
	for _, e in ipairs(ESPECIES) do
		if e == nombre then
			return true
		end
	end
	return false
end

-- Crea una pieza pegada a una parte del personaje
local function agregar(carpeta, nombre, tam, color, material, padre, offset, transparencia)
	local p = Instance.new("Part")
	p.Name = nombre
	p.Size = tam
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	p.CanCollide = false
	p.Massless = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	if transparencia then
		p.Transparency = transparencia
	end
	p.CFrame = padre.CFrame * offset
	p.Parent = carpeta
	local w = Instance.new("WeldConstraint")
	w.Part0 = padre
	w.Part1 = p
	w.Parent = p
	return p
end

-- Capa indigo con la estrella dorada de la Academia (todas las especies)
local function capa(carpeta, torso)
	agregar(carpeta, "Capa", Vector3.new(2.2, 3.2, 0.25), INDIGO, nil, torso, CFrame.new(0, -0.5, 0.7))
	agregar(carpeta, "EstrellaCapa", Vector3.new(0.8, 0.8, 0.1), ORO, Enum.Material.Neon, torso, CFrame.new(0, 0.3, 0.86) * CFrame.Angles(0, 0, math.rad(45)))
end

local function orejas(carpeta, cabeza, colorExt, colorPunta)
	for _, s in ipairs({ -1, 1 }) do
		local giro = CFrame.Angles(0, 0, math.rad(-s * 8))
		agregar(carpeta, "Oreja", Vector3.new(0.55, 0.9, 0.4), colorExt, nil, cabeza, CFrame.new(s * 0.6, 0.85, 0) * giro)
		agregar(carpeta, "PuntaOreja", Vector3.new(0.5, 0.35, 0.35), colorPunta, nil, cabeza, CFrame.new(s * 0.66, 1.4, 0) * giro)
	end
end

-- Cola de bloques. Devuelve la ultima pieza (la punta).
local function cola(carpeta, cadera, color, colorPunta, escala)
	local e = escala or 1
	agregar(carpeta, "Cola1", Vector3.new(0.7, 0.7, 0.9) * e, color, nil, cadera, CFrame.new(0, -0.2, 0.9))
	agregar(carpeta, "Cola2", Vector3.new(0.9, 0.9, 1.0) * e, color, nil, cadera, CFrame.new(0, 0.0, 1.7 * e))
	agregar(carpeta, "Cola3", Vector3.new(1.0, 1.0, 1.1) * e, color, nil, cadera, CFrame.new(0, 0.3, 2.5 * e))
	return agregar(carpeta, "PuntaCola", Vector3.new(0.9, 0.9, 0.9) * e, colorPunta, nil, cadera, CFrame.new(0, 0.6, 3.2 * e))
end

local function alas(carpeta, torso, color, colorB, tamSup, tamInf, transparencia, material)
	for _, s in ipairs({ -1, 1 }) do
		agregar(carpeta, "AlaSup", tamSup, color, material, torso, CFrame.new(s * 1.0, 1.0, 0.8) * CFrame.Angles(0, math.rad(-s * 25), math.rad(s * 12)), transparencia)
		agregar(carpeta, "AlaInf", tamInf, colorB, material, torso, CFrame.new(s * 1.0, -0.1, 0.8) * CFrame.Angles(0, math.rad(-s * 25), math.rad(s * -12)), transparencia)
	end
end

local CONSTRUIR = {}

CONSTRUIR.Humano = function(carpeta, p)
	local gorro = Color3.fromRGB(60, 50, 150)
	agregar(carpeta, "AlaSombrero", Vector3.new(3.4, 0.3, 3.4), gorro, nil, p.cabeza, CFrame.new(0, 0.65, 0))
	agregar(carpeta, "Banda", Vector3.new(2.5, 0.35, 2.5), ORO, nil, p.cabeza, CFrame.new(0, 0.9, 0))
	agregar(carpeta, "Cono1", Vector3.new(2.3, 0.9, 2.3), gorro, nil, p.cabeza, CFrame.new(0, 1.3, 0))
	agregar(carpeta, "Cono2", Vector3.new(1.6, 0.9, 1.6), gorro, nil, p.cabeza, CFrame.new(0.05, 2.1, 0))
	agregar(carpeta, "Cono3", Vector3.new(0.9, 0.9, 0.9), gorro, nil, p.cabeza, CFrame.new(0.15, 2.9, 0))
	if p.mano then
		agregar(carpeta, "Varita", Vector3.new(0.25, 2.2, 0.25), Color3.fromRGB(115, 78, 52), nil, p.mano, CFrame.new(0, -0.2, -1.0) * CFrame.Angles(math.rad(90), 0, 0))
		agregar(carpeta, "PuntaVarita", Vector3.new(0.45, 0.45, 0.45), Color3.fromRGB(53, 224, 240), Enum.Material.Neon, p.mano, CFrame.new(0, -0.2, -2.2))
	end
end

CONSTRUIR.Lunar = function(carpeta, p)
	local gris = Color3.fromRGB(170, 170, 185)
	orejas(carpeta, p.cabeza, gris, Color3.fromRGB(215, 215, 225))
	cola(carpeta, p.cadera, gris, Color3.fromRGB(225, 225, 235), 1)
end

CONSTRUIR.Ember = function(carpeta, p)
	local rojo = Color3.fromRGB(190, 55, 55)
	local oscuro = Color3.fromRGB(60, 45, 60)
	for _, s in ipairs({ -1, 1 }) do
		agregar(carpeta, "Cuerno", Vector3.new(0.35, 0.9, 0.35), oscuro, nil, p.cabeza, CFrame.new(s * 0.55, 0.8, -0.1) * CFrame.Angles(0, 0, math.rad(-s * 20)))
	end
	alas(carpeta, p.torso, Color3.fromRGB(170, 40, 60), Color3.fromRGB(200, 70, 50), Vector3.new(0.15, 2.6, 2.0), Vector3.new(0.15, 1.6, 1.5), nil, nil)
	cola(carpeta, p.cadera, rojo, Color3.fromRGB(255, 150, 40), 1)
end

CONSTRUIR.Fae = function(carpeta, p)
	alas(carpeta, p.torso, Color3.fromRGB(255, 170, 215), Color3.fromRGB(120, 235, 225), Vector3.new(0.12, 2.6, 1.7), Vector3.new(0.12, 1.7, 1.2), 0.4, Enum.Material.Neon)
	agregar(carpeta, "FlorPetalos", Vector3.new(0.6, 0.6, 0.3), Color3.fromRGB(255, 130, 190), nil, p.cabeza, CFrame.new(0.7, 0.55, -0.45))
	agregar(carpeta, "FlorCentro", Vector3.new(0.25, 0.25, 0.35), Color3.fromRGB(255, 220, 90), nil, p.cabeza, CFrame.new(0.7, 0.55, -0.55))
end

CONSTRUIR.Umbra = function(carpeta, p)
	local naranja = Color3.fromRGB(215, 100, 30)
	local negro = Color3.fromRGB(30, 25, 35)
	orejas(carpeta, p.cabeza, naranja, negro)
	local punta = cola(carpeta, p.cadera, naranja, negro, 1.3)
	local humo = Instance.new("ParticleEmitter")
	humo.Color = ColorSequence.new(Color3.fromRGB(170, 90, 255))
	humo.Rate = 10
	humo.Lifetime = NumberRange.new(1.2, 2)
	humo.Speed = NumberRange.new(1, 2)
	humo.SpreadAngle = Vector2.new(40, 40)
	humo.LightEmission = 0.6
	humo.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.9), NumberSequenceKeypoint.new(1, 0) })
	humo.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(1, 1) })
	humo.Parent = punta
end

local function aplicar(char, nombre)
	local viejo = char:FindFirstChild("AccesoriosManaveil")
	if viejo then
		viejo:Destroy()
	end
	local construir = CONSTRUIR[nombre]
	if not construir then
		return
	end
	local p = {}
	p.cabeza = char:FindFirstChild("Head")
	p.torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
	p.cadera = char:FindFirstChild("LowerTorso") or p.torso
	p.mano = char:FindFirstChild("RightHand") or char:FindFirstChild("Right Arm")
	if not p.cabeza or not p.torso then
		return
	end
	local carpeta = Instance.new("Folder")
	carpeta.Name = "AccesoriosManaveil"
	carpeta.Parent = char
	capa(carpeta, p.torso)
	construir(carpeta, p)
end

local function alAparecer(player, char)
	char:WaitForChild("Humanoid")
	char:WaitForChild("Head")
	task.wait(0.4)
	local especie = player:GetAttribute("Especie")
	if especie then
		aplicar(char, especie)
	end
end

local function conectar(player)
	player.CharacterAdded:Connect(function(char)
		alAparecer(player, char)
	end)
	if player.Character then
		task.spawn(alAparecer, player, player.Character)
	end
end

Players.PlayerAdded:Connect(conectar)
for _, player in ipairs(Players:GetPlayers()) do
	conectar(player)
end

-- Cuando el jugador elige una especie en la pantalla
local ultimo = {}
elegir.OnServerEvent:Connect(function(player, nombre)
	if typeof(nombre) ~= "string" or not esEspecie(nombre) then
		return
	end
	local ahora = os.clock()
	if ultimo[player] and ahora - ultimo[player] < 1 then
		return
	end
	ultimo[player] = ahora
	player:SetAttribute("Especie", nombre)
	if player.Character then
		aplicar(player.Character, nombre)
	end
end)

Players.PlayerRemoving:Connect(function(player)
	ultimo[player] = nil
end)

-- Boton "Cambiar de especie" en el Espejo de la Academia
task.spawn(function()
	local academia = workspace:WaitForChild("Academia", 15)
	if not academia then
		return
	end
	local espejo = academia:WaitForChild("EspejoDeEspecies", 15)
	local marco = espejo and espejo:WaitForChild("Marco", 15)
	if not marco then
		return
	end
	local pp = Instance.new("ProximityPrompt")
	pp.ActionText = "Cambiar de especie"
	pp.ObjectText = "Espejo de Especies"
	pp.HoldDuration = 0
	pp.MaxActivationDistance = 14
	pp.RequiresLineOfSight = false
	pp.Parent = marco
	pp.Triggered:Connect(function(player)
		mostrar:FireClient(player)
	end)
end)
]==]

local CLIENTE = [==[
-- MANAVEIL - Pantalla para elegir especie (lado del jugador)
-- Se abre sola la primera vez y tambien desde el Espejo de Especies.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local elegir = ReplicatedStorage:WaitForChild("ElegirEspecie")
local mostrar = ReplicatedStorage:WaitForChild("MostrarSeleccion")

local DATOS = {
	{
		nombre = "Humano",
		color = Color3.fromRGB(90, 105, 220),
		rasgo = "Aprendiz clásico",
		detalle = "Pasiva: -10% de espera entre hechizos.\n\nHabilidad: Sobrecarga Arcana (+30% de daño por 8 segundos).",
	},
	{
		nombre = "Lunar",
		color = Color3.fromRGB(110, 120, 150),
		rasgo = "Mitad lobo",
		detalle = "Pasiva: +8% de velocidad al caminar.\n\nHabilidad: Aullido Lunar (más velocidad y daño para el grupo por 8 segundos).",
	},
	{
		nombre = "Ember",
		color = Color3.fromRGB(200, 70, 60),
		rasgo = "Mitad dragón",
		detalle = "Pasiva: 20% de resistencia al fuego.\n\nHabilidad: Aliento de Dragón (cono de fuego frente a ti).",
	},
	{
		nombre = "Fae",
		color = Color3.fromRGB(220, 110, 190),
		rasgo = "Hada",
		detalle = "Pasiva: puedes planear al caer.\n\nHabilidad: Polvo Curativo (cura un poco al grupo cercano).",
	},
	{
		nombre = "Umbra",
		color = Color3.fromRGB(130, 70, 190),
		rasgo = "Mitad zorro de sombra",
		detalle = "Pasiva: los monstruos te pierden de vista más lejos.\n\nHabilidad: Paso de Sombra (salto rápido sin recibir daño por un instante).",
	},
}

local gui = Instance.new("ScreenGui")
gui.Name = "SeleccionEspecie"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.DisplayOrder = 50
gui.Enabled = false
gui.Parent = player:WaitForChild("PlayerGui")

local fondo = Instance.new("Frame")
fondo.Size = UDim2.fromScale(1, 1)
fondo.BackgroundColor3 = Color3.fromRGB(20, 12, 50)
fondo.BackgroundTransparency = 0.25
fondo.BorderSizePixel = 0
fondo.Parent = gui

local titulo = Instance.new("TextLabel")
titulo.Size = UDim2.new(0.8, 0, 0.1, 0)
titulo.Position = UDim2.new(0.1, 0, 0.06, 0)
titulo.BackgroundTransparency = 1
titulo.Text = "Elige tu especie"
titulo.TextScaled = true
titulo.Font = Enum.Font.FredokaOne
titulo.TextColor3 = Color3.fromRGB(245, 185, 33)
titulo.TextStrokeTransparency = 0.3
titulo.TextStrokeColor3 = Color3.fromRGB(40, 20, 80)
titulo.Parent = fondo

local sub = Instance.new("TextLabel")
sub.Size = UDim2.new(0.8, 0, 0.05, 0)
sub.Position = UDim2.new(0.1, 0, 0.17, 0)
sub.BackgroundTransparency = 1
sub.Text = "Podrás cambiarla después en el Espejo de Especies de la Academia."
sub.TextScaled = true
sub.Font = Enum.Font.Gotham
sub.TextColor3 = Color3.fromRGB(235, 225, 255)
sub.Parent = fondo

local lista = Instance.new("Frame")
lista.Size = UDim2.new(0.94, 0, 0.58, 0)
lista.Position = UDim2.new(0.03, 0, 0.26, 0)
lista.BackgroundTransparency = 1
lista.Parent = fondo

local layout = Instance.new("UIListLayout")
layout.FillDirection = Enum.FillDirection.Horizontal
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.Padding = UDim.new(0.01, 0)
layout.SortOrder = Enum.SortOrder.LayoutOrder
layout.Parent = lista

local cerrar = Instance.new("TextButton")
cerrar.Size = UDim2.new(0.14, 0, 0.07, 0)
cerrar.Position = UDim2.new(0.84, 0, 0.04, 0)
cerrar.BackgroundColor3 = Color3.fromRGB(80, 60, 140)
cerrar.Text = "Cerrar"
cerrar.TextScaled = true
cerrar.Font = Enum.Font.FredokaOne
cerrar.TextColor3 = Color3.new(1, 1, 1)
cerrar.Visible = false
cerrar.Parent = fondo
local cerrarEsquina = Instance.new("UICorner")
cerrarEsquina.Parent = cerrar
cerrar.Activated:Connect(function()
	gui.Enabled = false
end)

for i, d in ipairs(DATOS) do
	local card = Instance.new("TextButton")
	card.Name = d.nombre
	card.Text = ""
	card.AutoButtonColor = true
	card.BackgroundColor3 = d.color
	card.Size = UDim2.new(0.185, 0, 1, 0)
	card.LayoutOrder = i
	card.Parent = lista

	local esquina = Instance.new("UICorner")
	esquina.CornerRadius = UDim.new(0, 14)
	esquina.Parent = card

	local nombre = Instance.new("TextLabel")
	nombre.Size = UDim2.new(0.9, 0, 0.14, 0)
	nombre.Position = UDim2.new(0.05, 0, 0.03, 0)
	nombre.BackgroundTransparency = 1
	nombre.Text = d.nombre
	nombre.TextScaled = true
	nombre.Font = Enum.Font.FredokaOne
	nombre.TextColor3 = Color3.new(1, 1, 1)
	nombre.TextStrokeTransparency = 0.4
	nombre.Parent = card

	local rasgo = Instance.new("TextLabel")
	rasgo.Size = UDim2.new(0.9, 0, 0.08, 0)
	rasgo.Position = UDim2.new(0.05, 0, 0.18, 0)
	rasgo.BackgroundTransparency = 1
	rasgo.Text = d.rasgo
	rasgo.TextScaled = true
	rasgo.Font = Enum.Font.GothamMedium
	rasgo.TextColor3 = Color3.fromRGB(255, 240, 200)
	rasgo.Parent = card

	local detalle = Instance.new("TextLabel")
	detalle.Size = UDim2.new(0.88, 0, 0.5, 0)
	detalle.Position = UDim2.new(0.06, 0, 0.29, 0)
	detalle.BackgroundTransparency = 1
	detalle.Text = d.detalle
	detalle.TextWrapped = true
	detalle.TextScaled = true
	detalle.TextXAlignment = Enum.TextXAlignment.Left
	detalle.TextYAlignment = Enum.TextYAlignment.Top
	detalle.Font = Enum.Font.Gotham
	detalle.TextColor3 = Color3.new(1, 1, 1)
	detalle.Parent = card
	local limite = Instance.new("UITextSizeConstraint")
	limite.MaxTextSize = 18
	limite.MinTextSize = 8
	limite.Parent = detalle

	local boton = Instance.new("TextLabel")
	boton.Size = UDim2.new(0.8, 0, 0.1, 0)
	boton.Position = UDim2.new(0.1, 0, 0.86, 0)
	boton.BackgroundColor3 = Color3.fromRGB(245, 185, 33)
	boton.Text = "Elegir"
	boton.TextScaled = true
	boton.Font = Enum.Font.FredokaOne
	boton.TextColor3 = Color3.fromRGB(46, 42, 122)
	boton.Parent = card
	local botonEsquina = Instance.new("UICorner")
	botonEsquina.Parent = boton

	card.Activated:Connect(function()
		elegir:FireServer(d.nombre)
		gui.Enabled = false
	end)
end

local function abrir()
	cerrar.Visible = player:GetAttribute("Especie") ~= nil
	gui.Enabled = true
end

mostrar.OnClientEvent:Connect(abrir)

task.delay(1.5, function()
	if player:GetAttribute("Especie") == nil then
		abrir()
	end
end)
]==]

if not SPS then
	error("No encuentro StarterPlayerScripts. Abre StarterPlayer en el Explorer y avisame.")
end

local function remoto(nombre)
	local r = RS:FindFirstChild(nombre)
	if not r then
		r = Instance.new("RemoteEvent")
		r.Name = nombre
		r.Parent = RS
	end
end
remoto("ElegirEspecie")
remoto("MostrarSeleccion")

local function instalar(clase, nombre, padre, fuente)
	local viejo = padre:FindFirstChild(nombre)
	if viejo then
		viejo:Destroy()
	end
	local s = Instance.new(clase)
	s.Name = nombre
	s.Source = fuente
	s.Parent = padre
end

instalar("Script", "Especies", SSS, SERVIDOR)
instalar("LocalScript", "SeleccionEspecie", SPS, CLIENTE)

print("Manaveil: seleccion de especie instalada. Pulsa Play para probar.")
