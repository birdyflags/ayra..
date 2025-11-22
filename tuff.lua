local Ayra = {}
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local MarketplaceService = game:GetService("MarketplaceService")
local RunService = game:GetService("RunService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")
local Root = Instance.new("ScreenGui")
Root.Name = "AyraHub_Root"
Root.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local TWEENS = {
    UI = TweenInfo.new(0.35, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out),
    Toggle = TweenInfo.new(0.2, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out)
}

local COLORS = {
    MainBG = Color3.fromHex("1E1F24"),
    SidebarBG = Color3.fromHex("23242A"),
    SectionBG = Color3.fromHex("28292E"),
    Accent = Color3.fromHex("50C8FF"),
    Stroke = Color3.fromHex("3C3D46"),
    Text = Color3.fromHex("FFFFFF"),
    MutedText = Color3.fromHex("8E9297")
}

local UI_CONFIG = {
    CornerRadius = 8,
    HeaderHeight = 60,
    SidebarWidth = 220,
    MainWidth = 800,
    Height = 550,
    Padding = 12,
    ToggleKey = Enum.KeyCode.Insert
}

local BlurEffect = Instance.new("BlurEffect")
BlurEffect.Size = 0
BlurEffect.Parent = game:GetService("Lighting")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, UI_CONFIG.MainWidth + UI_CONFIG.SidebarWidth, 0, UI_CONFIG.Height)
MainFrame.Position = UDim2.fromScale(0.5, 0.5)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.BackgroundColor3 = COLORS.MainBG
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Visible = false

do
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, UI_CONFIG.CornerRadius)
    Corner.Parent = MainFrame
end

local function Tween(object, info, properties)
    return TweenService:Create(object, info, properties):Play()
end

local function GetGameInfo()
    local Info = MarketplaceService:GetProductInfo(game.PlaceId, Enum.InfoType.Asset)
    local ThumbURL = ("rbxassetid://383713028")
    local GameName = Info.Name or "Unknown Game"
    return GameName, ThumbURL
end

local function InitializeHeader(GameName, GameThumb)
    local Header = Instance.new("Frame")
    Header.Name = "Header"
    Header.Size = UDim2.new(1, 0, 0, UI_CONFIG.HeaderHeight)
    Header.Position = UDim2.new(0, 0, 0, -UI_CONFIG.HeaderHeight)
    Header.BackgroundColor3 = COLORS.SidebarBG
    Header.BorderSizePixel = 0
    Header.ZIndex = 2
    Header.Parent = MainFrame

    local HeaderBG = Instance.new("ImageLabel")
    HeaderBG.Name = "Background"
    HeaderBG.Size = UDim2.new(1, 0, 1, 0)
    HeaderBG.Image = GameThumb
    HeaderBG.ImageTransparency = 0.5
    HeaderBG.ScaleType = Enum.ScaleType.Crop
    HeaderBG.BackgroundTransparency = 1
    HeaderBG.Parent = Header

    local Blur = Instance.new("ImageLabel")
    Blur.Name = "BlurOverlay"
    Blur.Size = UDim2.new(1, 0, 1, 0)
    Blur.BackgroundColor3 = COLORS.SidebarBG
    Blur.BackgroundTransparency = 0
    Blur.ImageTransparency = 0.5
    Blur.Parent = HeaderBG

    local TextContainer = Instance.new("Frame")
    TextContainer.Name = "TextContainer"
    TextContainer.Size = UDim2.new(1, -UI_CONFIG.SidebarWidth - UI_CONFIG.Padding * 2, 1, 0)
    TextContainer.Position = UDim2.new(0, UI_CONFIG.SidebarWidth + UI_CONFIG.Padding, 0, 0)
    TextContainer.BackgroundTransparency = 1
    TextContainer.Parent = Header

    local List = Instance.new("UIListLayout")
    List.Name = "List"
    List.SortOrder = Enum.SortOrder.LayoutOrder
    List.Padding = UDim.new(0, 2)
    List.HorizontalAlignment = Enum.HorizontalAlignment.Left
    List.VerticalAlignment = Enum.VerticalAlignment.Center
    List.Parent = TextContainer

    local HubName = Instance.new("TextLabel")
    HubName.Name = "HubName"
    HubName.Text = "AYRA HUB"
    HubName.Font = Enum.Font.GothamBold
    HubName.TextSize = 24
    HubName.TextColor3 = COLORS.Accent
    HubName.BackgroundTransparency = 1
    HubName.LayoutOrder = 1
    HubName.Parent = TextContainer

    local GameText = Instance.new("TextLabel")
    GameText.Name = "GameName"
    GameText.Text = GameName
    GameText.Font = Enum.Font.Gotham
    GameText.TextSize = 14
    GameText.TextColor3 = COLORS.MutedText
    GameText.BackgroundTransparency = 1
    GameText.LayoutOrder = 2
    GameText.Parent = TextContainer

    Tween(Header, TWEENS.UI, {Position = UDim2.new(0, 0, 0, 0)})
end

local function ToggleUI(State)
    if State == MainFrame.Visible then return end
    MainFrame.Visible = true

    if State then
        Tween(BlurEffect, TWEENS.UI, {Size = 10})
        Tween(MainFrame, TWEENS.UI, {BackgroundTransparency = 0, Size = UDim2.new(0, UI_CONFIG.MainWidth + UI_CONFIG.SidebarWidth, 0, UI_CONFIG.Height)})
    else
        Tween(BlurEffect, TWEENS.UI, {Size = 0})
        Tween(MainFrame, TWEENS.UI, {BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 0)})
        delay(TWEENS.UI.Time, function()
            MainFrame.Visible = false
        end)
    end
end
Ayra.ToggleUI = ToggleUI

local function SetupPlatformToggle()
    local isMobile = UserInputService.TouchEnabled
    
    if isMobile then
        local MobileButton = Instance.new("TextButton")
        MobileButton.Name = "Ayra_MobileToggle"
        MobileButton.Text = "AYRA"
        MobileButton.Size = UDim2.new(0, 100, 0, 30)
        MobileButton.Position = UDim2.fromScale(0.5, 0.05)
        MobileButton.AnchorPoint = Vector2.new(0.5, 0)
        MobileButton.BackgroundColor3 = COLORS.SidebarBG
        MobileButton.TextColor3 = COLORS.Accent
        MobileButton.Font = Enum.Font.GothamBold
        MobileButton.TextSize = 18
        MobileButton.BorderSizePixel = 0
        MobileButton.ZIndex = 5

        local Corner = Instance.new("UICorner")
        Corner.CornerRadius = UDim.new(0, 4)
        Corner.Parent = MobileButton

        local Stroke = Instance.new("UIStroke")
        Stroke.Color = COLORS.Accent
        Stroke.Thickness = 1
        Stroke.Parent = MobileButton

        MobileButton.Parent = PlayerGui

        MobileButton.MouseButton1Click:Connect(function()
            ToggleUI(not MainFrame.Visible)
        end)
    else
        local function Prompt()
            local PromptFrame = Instance.new("Frame")
            PromptFrame.Size = UDim2.new(0.3, 0, 0.1, 0)
            PromptFrame.Position = UDim2.fromScale(0.5, 0.1)
            PromptFrame.AnchorPoint = Vector2.new(0.5, 0)
            PromptFrame.BackgroundColor3 = COLORS.SidebarBG
            PromptFrame.BorderSizePixel = 0
            PromptFrame.ZIndex = 5
            PromptFrame.Parent = PlayerGui

            local Corner = Instance.new("UICorner")
            Corner.CornerRadius = UDim.new(0, 8)
            Corner.Parent = PromptFrame

            local Label = Instance.new("TextLabel")
            Label.Size = UDim2.new(0.9, 0, 0.8, 0)
            Label.Position = UDim2.fromScale(0.5, 0.5)
            Label.AnchorPoint = Vector2.new(0.5, 0.5)
            Label.Text = "PC Detected: Press [INSERT] to toggle AYRA HUB."
            Label.TextColor3 = COLORS.Text
            Label.TextSize = 16
            Label.Font = Enum.Font.Gotham
            Label.BackgroundTransparency = 1
            Label.Parent = PromptFrame

            Tween(PromptFrame, TWEENS.UI, {BackgroundTransparency = 0})
            delay(5, function()
                Tween(PromptFrame, TWEENS.UI, {BackgroundTransparency = 1})
                PromptFrame:Destroy()
            end)
        end
        
        RunService.Heartbeat:Wait() 
        Prompt()

        UserInputService.InputBegan:Connect(function(Input, GameProcessed)
            if GameProcessed then return end
            if Input.KeyCode == UI_CONFIG.ToggleKey then
                ToggleUI(not MainFrame.Visible)
            end
        end)
    end
end

-- Component Functions
local AyraWindow = {}

function AyraWindow:NewTab(Name)
    local Window = self.Window
    local Sidebar = Window.Sidebar
    local ContentArea = Window.ContentArea
    local TabContent = ContentArea:FindFirstChild(Name)
    local Tabs = Window.Tabs
    
    if TabContent then return Tabs[Name] end

    local Button = Instance.new("TextButton")
    Button.Name = Name
    Button.Size = UDim2.new(1, 0, 0, 40)
    Button.BackgroundColor3 = COLORS.SidebarBG
    Button.TextColor3 = COLORS.Text
    Button.Text = Name
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 16
    Button.BorderSizePixel = 0
    Button.Parent = Sidebar.Tabs

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Button

    local Content = Instance.new("ScrollingFrame")
    Content.Name = Name
    Content.Size = UDim2.new(1, 0, 1, 0)
    Content.Position = UDim2.new(0, 0, 0, 0)
    Content.BackgroundColor3 = COLORS.MainBG
    Content.BackgroundTransparency = 1
    Content.BorderSizePixel = 0
    Content.Parent = ContentArea
    Content.Active = true
    Content.Visible = false

    local List = Instance.new("UIListLayout")
    List.Name = "ContentLayout"
    List.Padding = UDim.new(0, UI_CONFIG.Padding)
    List.Parent = Content

    local Tab = {Button = Button, Content = Content}

    Button.MouseButton1Click:Connect(function()
        for _, T in pairs(Tabs) do
            Tween(T.Button, TWEENS.UI, {BackgroundColor3 = COLORS.SidebarBG, TextColor3 = COLORS.Text})
            T.Content.Visible = false
        end
        Tween(Button, TWEENS.UI, {BackgroundColor3 = COLORS.Accent, TextColor3 = COLORS.MainBG})
        Content.Visible = true
        Window.CurrentTab = Name
    end)
    
    Tabs[Name] = Tab
    
    if Window.CurrentTab == "" then
        Button:Click()
    end

    return Tab
end

function AyraWindow:NewSection(Tab, Name)
    local Frame = Instance.new("Frame")
    Frame.Name = Name
    Frame.Size = UDim2.new(1, 0, 0, 0)
    Frame.AutomaticSize = Enum.AutomaticSize.Y
    Frame.BackgroundColor3 = COLORS.SectionBG
    Frame.BorderSizePixel = 0
    Frame.Parent = Tab.Content

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, UI_CONFIG.CornerRadius)
    Corner.Parent = Frame

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, UI_CONFIG.Padding)
    Padding.PaddingBottom = UDim.new(0, UI_CONFIG.Padding)
    Padding.PaddingLeft = UDim.new(0, UI_CONFIG.Padding)
    Padding.PaddingRight = UDim.new(0, UI_CONFIG.Padding)
    Padding.Parent = Frame

    local List = Instance.new("UIListLayout")
    List.Name = "SectionLayout"
    List.SortOrder = Enum.SortOrder.LayoutOrder
    List.Padding = UDim.new(0, 5)
    List.Parent = Frame

    local Section = {Frame = Frame}

    local Label = Instance.new("TextLabel")
    Label.Name = "Header"
    Label.Text = Name
    Label.Size = UDim2.new(1, 0, 0, 20)
    Label.Font = Enum.Font.GothamBold
    Label.TextSize = 16
    Label.TextColor3 = COLORS.Accent
    Label.BackgroundTransparency = 1
    Label.Parent = Frame
    
    return Section
end

function AyraWindow:NewToggle(Section, Name, Callback)
    local Frame = Instance.new("Frame")
    Frame.Name = Name
    Frame.Size = UDim2.new(1, 0, 0, 30)
    Frame.BackgroundColor3 = COLORS.SectionBG
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = Section.Frame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -50, 1, 0)
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Text = Name
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 14
    Label.TextColor3 = COLORS.Text
    Label.BackgroundTransparency = 1
    Label.Parent = Frame

    local Button = Instance.new("TextButton")
    Button.Name = "Toggle"
    Button.Size = UDim2.new(0, 40, 0, 20)
    Button.Position = UDim2.new(1, 0, 0.5, 0)
    Button.AnchorPoint = Vector2.new(1, 0.5)
    Button.BackgroundColor3 = COLORS.Stroke
    Button.BorderSizePixel = 0
    Button.Parent = Frame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(1, 0)
    Corner.Parent = Button

    local State = false
    local Circle = Instance.new("Frame")
    Circle.Name = "Circle"
    Circle.Size = UDim2.new(0, 16, 0, 16)
    Circle.Position = UDim2.new(0, 2, 0.5, 0)
    Circle.AnchorPoint = Vector2.new(0, 0.5)
    Circle.BackgroundColor3 = COLORS.Text
    Circle.BorderSizePixel = 0
    Circle.Parent = Button

    local CircleCorner = Instance.new("UICorner")
    CircleCorner.CornerRadius = UDim.new(1, 0)
    CircleCorner.Parent = Circle

    local function UpdateToggle()
        if State then
            Tween(Button, TWEENS.Toggle, {BackgroundColor3 = COLORS.Accent})
            Tween(Circle, TWEENS.Toggle, {Position = UDim2.new(1, -18, 0.5, 0)})
        else
            Tween(Button, TWEENS.Toggle, {BackgroundColor3 = COLORS.Stroke})
            Tween(Circle, TWEENS.Toggle, {Position = UDim2.new(0, 2, 0.5, 0)})
        end
    end
    UpdateToggle()

    Button.MouseButton1Click:Connect(function()
        State = not State
        UpdateToggle()
        if Callback then Callback(State) end
    end)
end

function AyraWindow:NewSlider(Section, Name, Min, Max, Start, Step, Callback)
    local Frame = Instance.new("Frame")
    Frame.Name = Name
    Frame.Size = UDim2.new(1, 0, 0, 40)
    Frame.BackgroundColor3 = COLORS.SectionBG
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = Section.Frame

    local TopLabel = Instance.new("TextLabel")
    TopLabel.Size = UDim2.new(1, 0, 0, 15)
    TopLabel.Position = UDim2.new(0, 0, 0, 0)
    TopLabel.TextXAlignment = Enum.TextXAlignment.Left
    TopLabel.Text = Name
    TopLabel.Font = Enum.Font.Gotham
    TopLabel.TextSize = 14
    TopLabel.TextColor3 = COLORS.Text
    TopLabel.BackgroundTransparency = 1
    TopLabel.Parent = Frame
    
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Name = "SliderFrame"
    SliderFrame.Size = UDim2.new(1, 0, 0, 15)
    SliderFrame.Position = UDim2.new(0, 0, 1, -15)
    SliderFrame.BackgroundColor3 = COLORS.SidebarBG
    SliderFrame.BorderSizePixel = 0
    SliderFrame.Parent = Frame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(1, 0)
    Corner.Parent = SliderFrame

    local Fill = Instance.new("Frame")
    Fill.Name = "Fill"
    Fill.Size = UDim2.new(0, 0, 1, 0)
    Fill.BackgroundColor3 = COLORS.Accent
    Fill.BorderSizePixel = 0
    Fill.Parent = SliderFrame

    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(1, 0)
    FillCorner.Parent = Fill

    local Handle = Instance.new("Frame")
    Handle.Name = "Handle"
    Handle.Size = UDim2.new(0, 12, 0, 12)
    Handle.AnchorPoint = Vector2.new(1, 0.5)
    Handle.BackgroundColor3 = COLORS.Text
    Handle.BorderSizePixel = 0
    Handle.Parent = Fill

    local HandleCorner = Instance.new("UICorner")
    HandleCorner.CornerRadius = UDim.new(1, 0)
    HandleCorner.Parent = Handle
    
    local ValueLabel = Instance.new("TextLabel")
    ValueLabel.Name = "Value"
    ValueLabel.Size = UDim2.new(0, 50, 0, 15)
    ValueLabel.Position = UDim2.new(1, 0, 0, 0)
    ValueLabel.AnchorPoint = Vector2.new(1, 0)
    ValueLabel.Text = Start
    ValueLabel.Font = Enum.Font.GothamBold
    ValueLabel.TextSize = 14
    ValueLabel.TextColor3 = COLORS.Accent
    ValueLabel.BackgroundTransparency = 1
    ValueLabel.Parent = TopLabel

    local Value = Start

    local function UpdateSlider(Input)
        local X = Input.Position.X
        local Bounds = SliderFrame.AbsoluteSize.X
        local NewX = math.clamp(X - SliderFrame.AbsolutePosition.X, 0, Bounds)
        local Ratio = NewX / Bounds
        
        local Diff = Max - Min
        Value = Min + Diff * Ratio
        Value = math.floor(Value / Step) * Step
        Value = math.clamp(Value, Min, Max)

        local NewRatio = (Value - Min) / Diff
        
        Tween(Fill, TWEENS.Toggle, {Size = UDim2.new(NewRatio, 0, 1, 0)})
        ValueLabel.Text = string.format("%.2f", Value)
        
        if Callback then Callback(Value) end
    end

    local IsDragging = false
    
    Handle.InputBegan:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
            IsDragging = true
            Handle:CaptureFocus()
            UpdateSlider(Input)
        end
    end)

    UserInputService.InputChanged:Connect(function(Input)
        if IsDragging and (Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch) then
            UpdateSlider(Input)
        end
    end)

    UserInputService.InputEnded:Connect(function(Input)
        if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
            IsDragging = false
        end
    end)
    
    local InitialRatio = (Start - Min) / (Max - Min)
    Fill.Size = UDim2.new(InitialRatio, 0, 1, 0)
end

function AyraWindow:NewButton(Section, Name, Callback)
    local Button = Instance.new("TextButton")
    Button.Name = Name
    Button.Size = UDim2.new(1, 0, 0, 35)
    Button.Text = Name
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 16
    Button.TextColor3 = COLORS.MainBG
    Button.BackgroundColor3 = COLORS.Accent
    Button.BorderSizePixel = 0
    Button.Parent = Section.Frame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Button

    local function OnHover(IsHover)
        if IsHover then
            Tween(Button, TWEENS.Toggle, {BackgroundTransparency = 0.8})
        else
            Tween(Button, TWEENS.Toggle, {BackgroundTransparency = 0})
        end
    end

    Button.MouseEnter:Connect(function() OnHover(true) end)
    Button.MouseLeave:Connect(function() OnHover(false) end)

    Button.MouseButton1Click:Connect(function()
        if Callback then Callback() end
    end)
end

function AyraWindow:NewDropdown(Section, Name, Items, Callback)
    local Frame = Instance.new("Frame")
    Frame.Name = Name
    Frame.Size = UDim2.new(1, 0, 0, 30)
    Frame.BackgroundColor3 = COLORS.SectionBG
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = Section.Frame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -60, 1, 0)
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Text = Name
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 14
    Label.TextColor3 = COLORS.Text
    Label.BackgroundTransparency = 1
    Label.Parent = Frame

    local Button = Instance.new("TextButton")
    Button.Name = "DropdownButton"
    Button.Size = UDim2.new(0, 120, 0, 30)
    Button.Position = UDim2.new(1, 0, 0.5, 0)
    Button.AnchorPoint = Vector2.new(1, 0.5)
    Button.BackgroundColor3 = COLORS.SidebarBG
    Button.TextColor3 = COLORS.Text
    Button.Text = Items[1] or "Select"
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 14
    Button.BorderSizePixel = 0
    Button.Parent = Frame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 4)
    Corner.Parent = Button

    local DropdownList = Instance.new("Frame")
    DropdownList.Name = "DropdownList"
    DropdownList.Size = UDim2.new(1, 0, 0, 0)
    DropdownList.Position = UDim2.new(0, 0, 1, 5)
    DropdownList.BackgroundColor3 = COLORS.SidebarBG
    DropdownList.BorderSizePixel = 0
    DropdownList.ClipsDescendants = true
    DropdownList.ZIndex = 3
    DropdownList.Visible = false
    DropdownList.Parent = Button.Parent.Parent.Parent.Parent 

    local ListLayout = Instance.new("UIListLayout")
    ListLayout.Name = "ListLayout"
    ListLayout.Padding = UDim.new(0, 1)
    ListLayout.Parent = DropdownList
    
    local IsOpen = false

    local function ToggleList(State)
        IsOpen = State
        if State then
            DropdownList.Visible = true
            local Height = #Items * 25 + 2
            Tween(DropdownList, TWEENS.UI, {Size = UDim2.new(1, 0, 0, Height)})
            DropdownList.Position = Button.AbsolutePosition - Frame.AbsolutePosition + Vector2.new(0, Button.Size.Y.Offset + 5)
        else
            Tween(DropdownList, TWEENS.UI, {Size = UDim2.new(1, 0, 0, 0)})
            delay(TWEENS.UI.Time, function() DropdownList.Visible = false end)
        end
    end

    local function NewItem(Text)
        local Item = Instance.new("TextButton")
        Item.Name = Text
        Item.Size = UDim2.new(1, 0, 0, 25)
        Item.Text = Text
        Item.Font = Enum.Font.Gotham
        Item.TextSize = 14
        Item.TextColor3 = COLORS.Text
        Item.BackgroundColor3 = COLORS.SidebarBG
        Item.BorderSizePixel = 0
        Item.Parent = DropdownList

        Item.MouseEnter:Connect(function() Tween(Item, TWEENS.Toggle, {BackgroundColor3 = COLORS.Accent}) end)
        Item.MouseLeave:Connect(function() Tween(Item, TWEENS.Toggle, {BackgroundColor3 = COLORS.SidebarBG}) end)
        
        Item.MouseButton1Click:Connect(function()
            Button.Text = Text
            ToggleList(false)
            if Callback then Callback(Text) end
        end)
    end
    
    for _, Item in Items do NewItem(Item) end

    Button.MouseButton1Click:Connect(function() ToggleList(not IsOpen) end)
end

function AyraWindow:NewMultiDropdown(Section, Name, Items, Callback)
    local Frame = Instance.new("Frame")
    Frame.Name = Name
    Frame.Size = UDim2.new(1, 0, 0, 30)
    Frame.BackgroundColor3 = COLORS.SectionBG
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = Section.Frame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -60, 1, 0)
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Text = Name
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 14
    Label.TextColor3 = COLORS.Text
    Label.BackgroundTransparency = 1
    Label.Parent = Frame

    local SelectedItems = {}
    
    local Button = Instance.new("TextButton")
    Button.Name = "MultiDropdownButton"
    Button.Size = UDim2.new(0, 120, 0, 30)
    Button.Position = UDim2.new(1, 0, 0.5, 0)
    Button.AnchorPoint = Vector2.new(1, 0.5)
    Button.BackgroundColor3 = COLORS.SidebarBG
    Button.TextColor3 = COLORS.Text
    Button.Text = "Select Multiple"
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 12
    Button.BorderSizePixel = 0
    Button.Parent = Frame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 4)
    Corner.Parent = Button

    local DropdownList = Instance.new("Frame")
    DropdownList.Name = "MultiDropdownList"
    DropdownList.Size = UDim2.new(1, 0, 0, 0)
    DropdownList.Position = UDim2.new(0, 0, 1, 5)
    DropdownList.BackgroundColor3 = COLORS.SidebarBG
    DropdownList.BorderSizePixel = 0
    DropdownList.ClipsDescendants = true
    DropdownList.ZIndex = 3
    DropdownList.Visible = false
    DropdownList.Parent = Button.Parent.Parent.Parent.Parent

    local ListLayout = Instance.new("UIListLayout")
    ListLayout.Name = "ListLayout"
    ListLayout.Padding = UDim.new(0, 1)
    ListLayout.Parent = DropdownList
    
    local IsOpen = false

    local function UpdateButtonText()
        if #SelectedItems == 0 then
            Button.Text = "Select Multiple"
        else
            Button.Text = #SelectedItems .. " Selected"
        end
    end

    local function ToggleList(State)
        IsOpen = State
        if State then
            DropdownList.Visible = true
            local Height = #Items * 25 + 2
            Tween(DropdownList, TWEENS.UI, {Size = UDim2.new(1, 0, 0, Height)})
            DropdownList.Position = Button.AbsolutePosition - Frame.AbsolutePosition + Vector2.new(0, Button.Size.Y.Offset + 5)
        else
            Tween(DropdownList, TWEENS.UI, {Size = UDim2.new(1, 0, 0, 0)})
            delay(TWEENS.UI.Time, function() DropdownList.Visible = false end)
        end
    end

    local function NewItem(Text)
        local Item = Instance.new("TextButton")
        Item.Name = Text
        Item.Size = UDim2.new(1, 0, 0, 25)
        Item.Text = Text
        Item.Font = Enum.Font.Gotham
        Item.TextSize = 14
        Item.TextColor3 = COLORS.Text
        Item.BackgroundColor3 = COLORS.SidebarBG
        Item.BorderSizePixel = 0
        Item.Parent = DropdownList
        
        local Indicator = Instance.new("Frame")
        Indicator.Name = "Indicator"
        Indicator.Size = UDim2.new(0, 10, 0, 10)
        Indicator.Position = UDim2.new(1, -15, 0.5, 0)
        Indicator.AnchorPoint = Vector2.new(1, 0.5)
        Indicator.BackgroundColor3 = COLORS.Stroke
        Indicator.BorderSizePixel = 0
        Indicator.Parent = Item

        local IndicatorCorner = Instance.new("UICorner")
        IndicatorCorner.CornerRadius = UDim.new(0, 2)
        IndicatorCorner.Parent = Indicator

        local IsSelected = false
        
        Item.MouseButton1Click:Connect(function()
            IsSelected = not IsSelected
            if IsSelected then
                Indicator.BackgroundColor3 = COLORS.Accent
                table.insert(SelectedItems, Text)
            else
                Indicator.BackgroundColor3 = COLORS.Stroke
                for i, v in ipairs(SelectedItems) do
                    if v == Text then
                        table.remove(SelectedItems, i)
                        break
                    end
                end
            end
            UpdateButtonText()
            if Callback then Callback(SelectedItems) end
        end)
    end
    
    for _, Item in Items do NewItem(Item) end

    Button.MouseButton1Click:Connect(function() ToggleList(not IsOpen) end)
end

function AyraWindow:NewKeybind(Section, Name, DefaultKey, Callback)
    local Frame = Instance.new("Frame")
    Frame.Name = Name
    Frame.Size = UDim2.new(1, 0, 0, 30)
    Frame.BackgroundColor3 = COLORS.SectionBG
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.Parent = Section.Frame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -60, 1, 0)
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Text = Name
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 14
    Label.TextColor3 = COLORS.Text
    Label.BackgroundTransparency = 1
    Label.Parent = Frame

    local Button = Instance.new("TextButton")
    Button.Name = "KeybindButton"
    Button.Size = UDim2.new(0, 80, 0, 25)
    Button.Position = UDim2.new(1, 0, 0.5, 0)
    Button.AnchorPoint = Vector2.new(1, 0.5)
    Button.BackgroundColor3 = COLORS.SidebarBG
    Button.TextColor3 = COLORS.Text
    Button.Text = DefaultKey.Name
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 14
    Button.BorderSizePixel = 0
    Button.Parent = Frame
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 4)
    Corner.Parent = Button

    local CurrentConnection
    
    local function StartKeyBind()
        Button.Text = "..."
        Tween(Button, TWEENS.Toggle, {BackgroundColor3 = COLORS.Accent})

        if CurrentConnection then CurrentConnection:Disconnect() end

        CurrentConnection = UserInputService.InputBegan:Connect(function(Input, GameProcessed)
            if GameProcessed then return end
            if Input.UserInputType == Enum.UserInputType.Keyboard then
                local Key = Input.KeyCode
                Button.Text = Key.Name
                Tween(Button, TWEENS.Toggle, {BackgroundColor3 = COLORS.SidebarBG})
                if Callback then Callback(Key) end
                CurrentConnection:Disconnect()
            end
        end)
    end

    Button.MouseButton1Click:Connect(StartKeyBind)
end

function AyraWindow:NewKeybindList(Tab, Bindings)
    local Frame = Instance.new("Frame")
    Frame.Name = "KeybindList"
    Frame.Size = UDim2.new(1, 0, 0, 0)
    Frame.AutomaticSize = Enum.AutomaticSize.Y
    Frame.BackgroundColor3 = COLORS.SectionBG
    Frame.BorderSizePixel = 0
    Frame.Parent = Tab.Content

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, UI_CONFIG.CornerRadius)
    Corner.Parent = Frame

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, UI_CONFIG.Padding)
    Padding.PaddingBottom = UDim.new(0, UI_CONFIG.Padding)
    Padding.PaddingLeft = UDim.new(0, UI_CONFIG.Padding)
    Padding.PaddingRight = UDim.new(0, UI_CONFIG.Padding)
    Padding.Parent = Frame

    local List = Instance.new("UIListLayout")
    List.Name = "ListLayout"
    List.SortOrder = Enum.SortOrder.LayoutOrder
    List.Padding = UDim.new(0, 5)
    List.Parent = Frame
    
    local Header = Instance.new("TextLabel")
    Header.Name = "Header"
    Header.Text = "KEYBIND LIST"
    Header.Size = UDim2.new(1, 0, 0, 20)
    Header.Font = Enum.Font.GothamBold
    Header.TextSize = 16
    Header.TextColor3 = COLORS.Accent
    Header.BackgroundTransparency = 1
    Header.Parent = Frame

    local function AddBinding(Name, Key)
        local KeyFrame = Instance.new("Frame")
        KeyFrame.Name = Name
        KeyFrame.Size = UDim2.new(1, 0, 0, 25)
        KeyFrame.BackgroundTransparency = 1
        KeyFrame.Parent = Frame

        local NameLabel = Instance.new("TextLabel")
        NameLabel.Size = UDim2.new(0.6, 0, 1, 0)
        NameLabel.TextXAlignment = Enum.TextXAlignment.Left
        NameLabel.Text = Name
        NameLabel.Font = Enum.Font.Gotham
        NameLabel.TextSize = 14
        NameLabel.TextColor3 = COLORS.Text
        NameLabel.BackgroundTransparency = 1
        NameLabel.Parent = KeyFrame
        
        local KeyLabel = Instance.new("TextLabel")
        KeyLabel.Size = UDim2.new(0.4, 0, 1, 0)
        KeyLabel.TextXAlignment = Enum.TextXAlignment.Right
        KeyLabel.Text = Key.Name
        KeyLabel.Font = Enum.Font.GothamBold
        KeyLabel.TextSize = 14
        KeyLabel.TextColor3 = COLORS.Accent
        KeyLabel.BackgroundTransparency = 1
        KeyLabel.Parent = KeyFrame
    end

    for Name, Key in pairs(Bindings) do
        AddBinding(Name, Key)
    end
end

function Ayra.new(Name)
    if MainFrame.Parent then return end

    local GameName, GameThumb = GetGameInfo()

    Root.Parent = PlayerGui
    MainFrame.Parent = Root

    local Sidebar = Instance.new("Frame")
    Sidebar.Name = "Sidebar"
    Sidebar.Size = UDim2.new(0, UI_CONFIG.SidebarWidth, 1, 0)
    Sidebar.BackgroundColor3 = COLORS.SidebarBG
    Sidebar.BorderSizePixel = 0
    Sidebar.ZIndex = 2
    Sidebar.Parent = MainFrame

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, UI_CONFIG.CornerRadius)
    Corner.Parent = Sidebar

    local Padding = Instance.new("UIPadding")
    Padding.PaddingTop = UDim.new(0, 15)
    Padding.PaddingBottom = UDim.new(0, 15)
    Padding.PaddingLeft = UDim.new(0, 10)
    Padding.PaddingRight = UDim.new(0, 10)
    Padding.Parent = Sidebar

    local List = Instance.new("UIListLayout")
    List.Name = "SidebarList"
    List.SortOrder = Enum.SortOrder.LayoutOrder
    List.Padding = UDim.new(0, 10)
    List.Parent = Sidebar

    local Title = Instance.new("TextLabel")
    Title.Name = "Title"
    Title.Text = Name
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 30
    Title.TextColor3 = COLORS.Accent
    Title.BackgroundTransparency = 1
    Title.LayoutOrder = 1
    Title.Size = UDim2.new(1, 0, 0, 35)
    Title.Parent = Sidebar
    
    local Spacer = Instance.new("Frame")
    Spacer.Name = "Spacer"
    Spacer.Size = UDim2.new(1, 0, 0, 10)
    Spacer.BackgroundTransparency = 1
    Spacer.LayoutOrder = 2
    Spacer.Parent = Sidebar

    local Tabs = Instance.new("Frame")
    Tabs.Name = "Tabs"
    Tabs.Size = UDim2.new(1, 0, 1, -50)
    Tabs.AutomaticSize = Enum.AutomaticSize.Y
    Tabs.BackgroundTransparency = 1
    Tabs.LayoutOrder = 3
    Tabs.Parent = Sidebar

    local TabsList = Instance.new("UIListLayout")
    TabsList.Name = "TabsList"
    TabsList.SortOrder = Enum.SortOrder.LayoutOrder
    TabsList.Padding = UDim.new(0, 5)
    TabsList.Parent = Tabs

    local ContentArea = Instance.new("Frame")
    ContentArea.Name = "ContentArea"
    ContentArea.Size = UDim2.new(1, -UI_CONFIG.SidebarWidth, 1, -UI_CONFIG.HeaderHeight)
    ContentArea.Position = UDim2.new(0, UI_CONFIG.SidebarWidth, 0, UI_CONFIG.HeaderHeight)
    ContentArea.BackgroundTransparency = 1
    ContentArea.ClipsDescendants = true
    ContentArea.Parent = MainFrame
    
    local ContentPadding = Instance.new("UIPadding")
    ContentPadding.PaddingTop = UDim.new(0, UI_CONFIG.Padding)
    ContentPadding.PaddingBottom = UDim.new(0, UI_CONFIG.Padding)
    ContentPadding.PaddingLeft = UDim.new(0, UI_CONFIG.Padding)
    ContentPadding.PaddingRight = UDim.new(0, UI_CONFIG.Padding)
    ContentPadding.Parent = ContentArea

    local Window = {
        Window = {
            Frame = MainFrame,
            Sidebar = Sidebar,
            ContentArea = ContentArea,
            Tabs = {},
            CurrentTab = ""
        }
    }
    
    for k, v in pairs(AyraWindow) do Window[k] = v end

    InitializeHeader(GameName, GameThumb)
    SetupPlatformToggle()

    return Window
end

function Ayra.Notify(Title, Text, Time)
    local Duration = Time or 4
    local Notification = Instance.new("Frame")
    Notification.Size = UDim2.new(0, 250, 0, 60)
    Notification.Position = UDim2.fromScale(1, 1) + UDim2.new(-260, 0, -70, 0)
    Notification.AnchorPoint = Vector2.new(1, 1)
    Notification.BackgroundColor3 = COLORS.SidebarBG
    Notification.BorderSizePixel = 0
    Notification.ZIndex = 5
    Notification.Parent = Root

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, UI_CONFIG.CornerRadius)
    Corner.Parent = Notification
    
    local Stroke = Instance.new("UIStroke")
    Stroke.Color = COLORS.Accent
    Stroke.Thickness = 3
    Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Stroke.Parent = Notification

    local Padding = Instance.new("UIPadding")
    Padding.PaddingAll = UDim.new(0, 10)
    Padding.Parent = Notification

    local List = Instance.new("UIListLayout")
    List.Name = "List"
    List.SortOrder = Enum.SortOrder.LayoutOrder
    List.Padding = UDim.new(0, 3)
    List.Parent = Notification
    
    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.Text = Title
    TitleLabel.Font = Enum.Font.GothamBold
    TitleLabel.TextSize = 16
    TitleLabel.TextColor3 = COLORS.Accent
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Size = UDim2.new(1, -20, 0, 18)
    TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
    TitleLabel.Parent = Notification
    
    local TextLabel = Instance.new("TextLabel")
    TextLabel.Text = Text
    TextLabel.Font = Enum.Font.Gotham
    TextLabel.TextSize = 12
    TextLabel.TextColor3 = COLORS.Text
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, -20, 0, 14)
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.Parent = Notification

    local CloseButton = Instance.new("TextButton")
    CloseButton.Text = "X"
    CloseButton.Font = Enum.Font.Gotham
    CloseButton.TextSize = 14
    CloseButton.TextColor3 = COLORS.Text
    CloseButton.BackgroundColor3 = COLORS.SidebarBG
    CloseButton.BackgroundTransparency = 1
    CloseButton.Size = UDim2.new(0, 15, 0, 15)
    CloseButton.Position = UDim2.new(1, -15, 0, 5)
    CloseButton.AnchorPoint = Vector2.new(1, 0)
    CloseButton.Parent = Notification
    
    local function Dismiss()
        Tween(Notification, TWEENS.UI, {Position = UDim2.fromScale(1, 1) + UDim2.new(-260, 0, 70, 0)})
        delay(TWEENS.UI.Time, function() Notification:Destroy() end)
    end
    
    CloseButton.MouseButton1Click:Connect(Dismiss)

    Tween(Notification, TWEENS.UI, {Position = UDim2.fromScale(1, 1) + UDim2.new(-260, 0, -70, 0)})

    delay(Duration, Dismiss)
end

return Ayra
