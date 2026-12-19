--[[
	Leaderstats.server.lua
	Coloque em: ServerScriptService (como Script)

	Cria a tabela de pontuação (leaderstats) para cada jogador
	e salva/carrega as Moedas usando DataStoreService.

	Para o salvamento funcionar no Studio, ative:
	Game Settings > Security > "Enable Studio Access to API Services"
]]

local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")

local store = DataStoreService:GetDataStore("MoedasDosJogadores_v1")

local function chaveDo(jogador)
	return "Jogador_" .. jogador.UserId
end

local function carregar(jogador)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats" -- o nome precisa ser exatamente este
	leaderstats.Parent = jogador

	local moedas = Instance.new("IntValue")
	moedas.Name = "Moedas"
	moedas.Value = 0
	moedas.Parent = leaderstats

	local ok, dados = pcall(function()
		return store:GetAsync(chaveDo(jogador))
	end)

	if ok and typeof(dados) == "number" then
		moedas.Value = dados
	elseif not ok then
		warn("Falha ao carregar dados de " .. jogador.Name .. ": " .. tostring(dados))
	end
end

local function salvar(jogador)
	local leaderstats = jogador:FindFirstChild("leaderstats")
	local moedas = leaderstats and leaderstats:FindFirstChild("Moedas")
	if not moedas then
		return
	end

	local ok, erro = pcall(function()
		store:SetAsync(chaveDo(jogador), moedas.Value)
	end)

	if not ok then
		warn("Falha ao salvar dados de " .. jogador.Name .. ": " .. tostring(erro))
	end
end

Players.PlayerAdded:Connect(carregar)
Players.PlayerRemoving:Connect(salvar)

-- Jogadores que entraram antes do script rodar
for _, jogador in ipairs(Players:GetPlayers()) do
	task.spawn(carregar, jogador)
end

-- Salva todo mundo quando o servidor desliga
game:BindToClose(function()
	if RunService:IsStudio() then
		task.wait(1)
	end
	for _, jogador in ipairs(Players:GetPlayers()) do
		task.spawn(salvar, jogador)
	end
	task.wait(2)
end)
