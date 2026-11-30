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
