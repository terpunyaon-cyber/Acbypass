if not getgenv().ACBYPASS then
    task.spawn(function()
    xpcall(function()
        
    end, warn)
end)
        repeat task.wait(2)
            if game.Players.LocalPlayer.PlayerGui:FindFirstChild('SplashScreenGui') 
            and not game.Players.LocalPlayer:GetAttribute('InMenuCharacterCreator') 
            and not game.Players.LocalPlayer.PlayerGui:FindFirstChild('Slideshow'):FindFirstChild('SlideshowHolder').Visible then
                
                game:GetService("GuiService").SelectedObject = game.Players.LocalPlayer.PlayerGui:FindFirstChild('SplashScreenGui').Frame.PlayButton
                game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.Return, false, game)

            elseif not game.Players.LocalPlayer.PlayerGui:FindFirstChild('SplashScreenGui') 
            and game.Players.LocalPlayer:GetAttribute('InMenuCharacterCreator') then
                
                game:GetService("GuiService").SelectedObject = game.Players.LocalPlayer.PlayerGui:FindFirstChild('CharacterCreator'):FindFirstChild('MenuFrame').AvatarMenuSkipButton
                game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.Return, false, game)

            elseif game.Players.LocalPlayer.PlayerGui:FindFirstChild('SplashScreenGui') 
            and not game.Players.LocalPlayer:GetAttribute('InMenuCharacterCreator') 
            and game.Players.LocalPlayer.PlayerGui:FindFirstChild('Slideshow'):FindFirstChild('SlideshowHolder').Visible then
                
                game:GetService("GuiService").SelectedObject = game.Players.LocalPlayer.PlayerGui:FindFirstChild('Slideshow'):FindFirstChild('SlideshowHolder'):FindFirstChild('SlideshowCloseButton')
                game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.Return, false, game)
                game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.Return, false, game)

            elseif not game.Players.LocalPlayer.PlayerGui:FindFirstChild('SplashScreenGui') 
            and not game.Players.LocalPlayer:GetAttribute('InMenuCharacterCreator') 
            and not game.Players.LocalPlayer.PlayerGui:FindFirstChild('Slideshow'):FindFirstChild('SlideshowHolder').Visible then
                
                local Net = require(game.ReplicatedStorage.Modules.Core.Net)

                local func = debug.getupvalue(Net.get,2)
                debug.setconstant(func,3,"___Bypass")
                debug.setconstant(func,4,"___Bypass")

                warn("Bypass success")

                identifyexecutor = nil 
                task.wait()
                game:GetService("GuiService").SelectedObject = nil
                getgenv().ACBYPASS = true
            end
        until getgenv().ACBYPASS
    end,warn)
end

repeat task.wait() until getgenv().ACBYPASS

