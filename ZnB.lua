local lp = game:GetService("Players").LocalPlayer
local gui = lp.PlayerGui:FindFirstChild("Event", true)

if gui then
    print(">> ACCESSING EVENT CORE...")
    
    -- Mencari semua tombol di dalam folder Reward yang kita lihat di log tadi
    for _, v in pairs(gui:GetDescendants()) do
        if v:IsA("TextButton") or v:IsA("ImageButton") then
            -- Fokus pada tombol yang memiliki nama 'Claim' atau 'Reward'
            if v.Name:lower():match("claim") or v.Parent.Name:lower():match("reward") then
                print(">> FORCING SIGNAL ON: " .. v:GetFullName())
                
                -- METODE 1: Memaksa aktivasi semua koneksi terdaftar
                local cons = getconnections(v.MouseButton1Click)
                for _, con in pairs(cons) do
                    -- Menggunakan pcall agar tidak error seperti sebelumnya
                    pcall(function() 
                        con:Fire() 
                        print(">> SIGNAL FIRED!")
                    end)
                end
                
                -- METODE 2: Simulasi Input Virtual (Bypass proteksi script)
                -- Kita panggil fungsi internal 'Activated' secara paksa
                pcall(function()
                    v:Activated:Connect(function() print("BYPASSED!") end)
                    -- Beberapa game menyimpan fungsi klaim di atribut 'Custom'
                    local remote = v:FindFirstChildOfClass("RemoteEvent") or v:FindFirstChildOfClass("RemoteFunction")
                    if remote then
                        remote:FireServer()
                        print(">> DIRECT REMOTE INJECTED!")
                    end
                end)
            end
        end
    end
else
    warn("UI EVENT TIDAK DITEMUKAN! Buka dulu menunya.")
end