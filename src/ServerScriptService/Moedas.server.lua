--[[
	Moedas.server.lua
	Coloque em: ServerScriptService (como Script)

	Faz moedas douradas aparecerem em posições aleatórias do mapa.
	Ao tocar numa moeda, o jogador ganha pontos (leaderstats.Moedas)
	e a moeda some, reaparecendo depois em outro lugar.

	Requer o script Leaderstats.server.lua.
]]

local Players = game:GetService("Players")

-- ===== CONFIGURAÇÕES =====
local QUANTIDADE_DE_MOEDAS = 15
local VALOR_DA_MOEDA = 1
local TEMPO_PARA_REAPARECER = 5 -- segundos
local AREA_TAMANHO = 100 -- moedas aparecem entre -AREA e +AREA em X e Z
local ALTURA = 3
-- =========================

local pasta = Instance.new("Folder")
pasta.Name = "Moedas"
pasta.Parent = workspace

local function posicaoAleatoria()
	return Vector3.new(
		math.random(-AREA_TAMANHO, AREA_TAMANHO),
		ALTURA,
		math.random(-AREA_TAMANHO, AREA_TAMANHO)
	)
end

local function criarMoeda()
	local moeda = Instance.new("Part")
	moeda.Name = "Moeda"
	moeda.Shape = Enum.PartType.Cylinder
	moeda.Size = Vector3.new(0.4, 2.5, 2.5)
	moeda.Color = Color3.fromRGB(255, 200, 0)
	moeda.Material = Enum.Material.Neon
	moeda.Anchored = true
	moeda.CanCollide = false
	moeda.CFrame = CFrame.new(posicaoAleatoria()) * CFrame.Angles(0, 0, math.rad(90))
	moeda.Parent = pasta

	local coletada = false

	moeda.Touched:Connect(function(parte)
		if coletada then
			return
		end

		local personagem = parte.Parent
		local humanoid = personagem and personagem:FindFirstChildOfClass("Humanoid")
		local jogador = Players:GetPlayerFromCharacter(personagem)
		if not (humanoid and jogador and humanoid.Health > 0) then
			return
		end

		local leaderstats = jogador:FindFirstChild("leaderstats")
		local moedas = leaderstats and leaderstats:FindFirstChild("Moedas")
		if not moedas then
			return
		end

		coletada = true
		moedas.Value += VALOR_DA_MOEDA

		moeda.Transparency = 1
		task.wait(TEMPO_PARA_REAPARECER)

		moeda.CFrame = CFrame.new(posicaoAleatoria()) * CFrame.Angles(0, 0, math.rad(90))
		moeda.Transparency = 0
		coletada = false
	end)

	return moeda
end

for _ = 1, QUANTIDADE_DE_MOEDAS do
	criarMoeda()
end

-- Faz todas as moedas girarem
local angulo = 0
game:GetService("RunService").Heartbeat:Connect(function(dt)
	angulo += dt * 2
	for _, moeda in ipairs(pasta:GetChildren()) do
		local pos = moeda.Position
		moeda.CFrame = CFrame.new(pos) * CFrame.Angles(0, angulo, math.rad(90))
	end
end)
