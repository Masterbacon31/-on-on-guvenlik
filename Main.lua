local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Karakter hatasi olmamasi icin temiz link
local url = "https://raw.githubusercontent.com/ooguz/turkce-kufur-noktalama-ve-yazim-hatalari/master/kufurler.txt"
local badWords = {}

-- Veri cekme islemi (Pcall ile hata kontrolü)
local status, data = pcall(function()
    return HttpService:GetAsync(url)
end)

if status then
    print("System: Data Loaded Successfully")
    -- Satirlari temizce ayikla
    for word in data:gmatch("[^\r\n]+") do
        local cleanWord = word:lower():gsub("%s+", "") -- Bosluklari temizle
        table.insert(badWords, cleanWord)
    end
else
    warn("System: Connection Error")
end

-- Sohbeti yakala
LocalPlayer.Chatted:Connect(function(message)
    local msg = message:lower()
    local isBad = false
    
    for _, word in pairs(badWords) do
        if string.find(msg, word) then
            isBad = true
            break
        end
    end
    
    if isBad then
        -- Kufur varsa sunucuya bu temiz mesaji gonder
        local chatEvent = ReplicatedStorage:WaitForChild("DefaultChatSystemChatEvents"):WaitForChild("SayMessageRequest")
        chatEvent:FireServer("Nezaket kurallari onemlidir.", "All")
    end
end)
