Add-Type -AssemblyName PresentationFramework
Add-Type -AssemblyName PresentationCore
Add-Type -AssemblyName WindowsBase

$script:kaomojis = @(
    '(＾▽＾)', '(｡♥‿♥｡)', '(づ｡◕‿‿◕｡)づ', '(ง •̀_•́)ง', '¯\_(ツ)_/¯',
    '(ಥ﹏ಥ)', '(¬‿¬)', '(ﾉ◕ヮ◕)ﾉ*:･ﾟ✧', '(っ˘ω˘ς )', '(๑˃ᴗ˂)ﻭ',
    '(╯°□°）╯︵ ┻━┻', '┬─┬ノ( º _ ºノ)', '(｡•̀ᴗ-)✧', '(✿◠‿◠)', '(☞ﾟヮﾟ)☞',
    '☜(ﾟヮﾟ☜)', '(づ￣ ³￣)づ', '(；￣Д￣)', '(ノಠ益ಠ)ノ彡┻━┻', '( ´ ▽ ` )ﾉ',
    '(・_・;)', '(￣ω￣)', '(๑•̀ㅂ•́)و✧', '(≧◡≦)', '(╥_╥)',
    'ヽ(・∀・)ﾉ', '(ᵔᴥᵔ)', '(=^･ω･^=)', 'ฅ^•ﻌ•^ฅ', '(•̀o•́)ง',
    '(づ￣ ³￣)づ', '( ˘ ³˘)♥', '( ˙꒳​˙ )', '(ﾉ´ヮ`)ﾉ*: ･ﾟ', '(๑˘︶˘๑)',
    '(｡•́︿•̀｡)', '(ノ_<。)', '(>_<)', '(o_O)', '(⊙_⊙)',
    '(￣ヘ￣)', '(눈_눈)', '(¬_¬)', '(；¬д¬)', '(＃`Д´)',
    'ヽ(｀⌒´)ノ', '(╬ Ò﹏Ó)', 'ヽ(ಠ_ಠ)ノ', '(งಠ益ಠ)ง',
    '(づ｡◕‿‿◕｡)づ', '(つ≧▽≦)つ', '(つ✧ω✧)つ', '(づ￣ ³￣)づ',
    '(* ^ ω ^)', '(o^▽^o)', '(⌒▽⌒)☆', '٩(◕‿◕｡)۶', 'ヽ(o^―^o)ﾉ',
    '(´｡• ᵕ •｡`)', '(｡･ω･｡)', '(✧ω✧)', '(☆▽☆)', '(ﾉ´ з `)ノ',
    '(￣▽￣)', '(＾◡＾)', '(´ ∀ ` *)', '(≧▽≦)', '(๑˃̵ᴗ˂̵)و',
    '(´• ω •`)', '(◕‿◕)', '(⌒ω⌒)', '(*≧ω≦*)', '(っ◔◡◔)っ ♥',
    '(づ◡ど)', '(๑˘ᴗ˘๑)', '(´｡• ω •｡`)', '(♡°▽°♡)', '(´ ε ` )♡',
    '(｡•̀ᴗ-)✧', '(๑˃ᴗ˂)ﻭ', '(ﾉ◕ヮ◕)ﾉ*:･ﾟ✧', '☆*:.｡.o(≧▽≦)o.｡.:*☆',
    '(╥﹏╥)', '(ಥ_ಥ)', '(இ﹏இ`｡)', '(｡•́︿•̀｡)', '(っ˘̩╭╮˘̩)っ',
    '(ノ_<。)', '(╯︵╰,)', '(｡╯︵╰｡)', '(T_T)', '(；ω；)',
    '(>_<)', '(｡•́︿•̀｡)', '(っ- ‸ - ς)', '(ಥ﹏ಥ)', '(; ω ; )',
    '(¬‿¬)', '(￣ω￣)', '(ಡωಡ)', '(¬_¬)', '(￣へ￣)',
    '(￢_￢)', '(¬ ¬ )', '(¬､¬)', '(눈_눈)', '( ͡° ͜ʖ ͡°)',
    '¯\_(ツ)_/¯', '┐(￣ヘ￣)┌', '┐(︶▽︶)┌', '╮(￣_￣)╭', 'ヽ(ー_ー )ノ',
    '(￣～￣;)', '(・_・ヾ', '(・・ ) ?', '(」°ロ°)」', '(⊙_⊙)',
    '(°ロ°) !', '(O_O;)', '(ﾟДﾟ;)', '(」ﾟロﾟ)」', '(」°ロ°)」',
    '(ง •̀_•́)ง', '(๑•̀ㅂ•́)و✧', '٩(｡•́‿•̀｡)۶', '( •̀ᴗ•́ )و ̑̑', 'ᕦ(ò_óˇ)ᕤ',
    '(งಠ益ಠ)ง', '٩(๑`^´๑)۶', '(๑•̀д•́๑)', '( •̀ω•́ )σ', 'ᕙ(⇀‸↼‶)ᕗ',
    '(╯°□°）╯︵ ┻━┻', '(ノಠ益ಠ)ノ彡┻━┻', '(┛◉Д◉)┛彡┻━┻',
    '┬─┬ノ( º _ ºノ)', '┬─┬⃰͡ (ᵔᵕᵔ͜ )', '(╯ರ ~ ರ）╯︵ ┻━┻',
    '(づ｡◕‿‿◕｡)づ', '(つ≧▽≦)つ', '(つ✧ω✧)つ', '(づ￣ ³￣)づ', 'ლ(╹◡╹ლ)',
    '(っ˘ω˘ς )', '( ˘⌣˘)♡(˘⌣˘ )', '(♡˙︶˙♡)', '( ˘ ³˘)♥', '(´ ε ` )♡',
    '(=^･ω･^=)', '(=｀ω´=)', '(=ＴェＴ=)', '(=^･^=)', 'ฅ^•ﻌ•^ฅ',
    '(=①ω①=)', '(=^-ω-^=)', '(ΦωΦ)', '(=^‥^=)', 'ฅ(＾・ω・＾ฅ)',
    '(•ㅅ•)', '(ᵔᴥᵔ)', 'ʕ•ᴥ•ʔ', 'ʕ￫ᴥ￩ʔ', 'ʕ •́؈•̀ ₎',
    '(◕ᴥ◕)', 'ʕっ•ᴥ•ʔっ', 'ʕノ•ᴥ•ʔノ ︵ ┻━┻', '(ᵔᴥᵔ)', 'U・ᴥ・U',
    '(☞ﾟヮﾟ)☞', '☜(ﾟヮﾟ☜)', '(☞ﾟ∀ﾟ)☞', '☜(⌒▽⌒)☞', '(☞⌐▀͡ ͜ʖ͡▀ )☞',
    '♪┏(・o･)┛♪', '└(＾＾)┐', '┌(＾＾)┘', 'ヾ(⌐■_■)ノ♪', 'ヽ(´▽`)/',
    '(｡♥‿♥｡)', '(♡°▽°♡)', '(´♡‿♡`)', '(♥ω♥*)', '(♡μ_μ)',
    '(ღ˘⌣˘ღ)', '(´ ω `♡)', '(♡˙︶˙♡)', 'ლ(´ڡ`ლ)', '(๑♡⌓♡๑)',
    '(•̀ᴗ•́)و', '(ᵔ◡ᵔ)', '(✿◠‿◠)', '(•‿•)', '(◕‿◕✿)',
    '(｡•̀ᴗ-)✧', '(๑˃ᴗ˂)ﻭ', '(✧ω✧)', '(☆▽☆)', '(≧◡≦)',
    '(づ｡◕‿‿◕｡)づ', '(っ˘ω˘ς )', '( ˙꒳​˙ )', '( ´ ▽ ` )ﾉ', '(* ^ ω ^)',
    '(•̀o•́)ง', '٩(◕‿◕｡)۶', '(๑•̀ㅂ•́)و✧', 'ᕦ(ò_óˇ)ᕤ', '(ง •̀_•́)ง'
)

$script:kaomojisByCategory = [ordered]@{
    'Feliz' = @(
        '(＾▽＾)', '(o^▽^o)', '(⌒▽⌒)☆', '٩(◕‿◕｡)۶', 'ヽ(o^―^o)ﾉ',
        '(￣▽￣)', '(＾◡＾)', '(´ ∀ ` *)', '(≧▽≦)', '(≧◡≦)',
        '(◕‿◕)', '(⌒ω⌒)', '(*≧ω≦*)', '(✿◠‿◠)', '(•‿•)',
        '(ᵔ◡ᵔ)', '(๑˘ᴗ˘๑)', '(´｡• ᵕ •｡`)', '( ´ ▽ ` )ﾉ', '(๑˃ᴗ˂)ﻭ',
        '(｡◕‿◕｡)', '٩(ˊᗜˋ*)و', 'ヽ(*⌒▽⌒*)ﾉ', '(๑>ᴗ<๑)',
        '(≧∇≦)/', '＼(＾▽＾)／', '(*^▽^*)', '(⌒‿⌒)'
    )
    'Triste' = @(
        '(ಥ﹏ಥ)', '(╥﹏╥)', '(ಥ_ಥ)', '(இ﹏இ`｡)', '(｡•́︿•̀｡)',
        '(ノ_<。)', '(╯︵╰,)', '(｡╯︵╰｡)', '(T_T)', '(；ω；)',
        '(っ˘̩╭╮˘̩)っ', '(っ- ‸ - ς)', '(; ω ; )', '(╥_╥)',
        '(｡•́︵•̀｡)', '(つ﹏⊂)', '(╥ω╥)', '(｡T ω T｡)',
        '(ಥ﹏ಥ｡)', '(ノД`)・゜・。', '(っω｀-。)', '(ಢ‸ಢ)'
    )
    'Apaixonado' = @(
        '(｡♥‿♥｡)', '(♡°▽°♡)', '(´♡‿♡`)', '(♥ω♥*)', '(♡μ_μ)',
        '(ღ˘⌣˘ღ)', '(´ ω `♡)', '( ˘ ³˘)♥', '(´ ε ` )♡', '(๑♡⌓♡๑)',
        '(♡˙︶˙♡)', '(づ￣ ³￣)づ', '( ˘⌣˘)♡(˘⌣˘ )', '(っ◔◡◔)っ ♥',
        '(｡･ω･｡)ﾉ♡', '(♡>ω<♡)', '(´,,•ω•,,)♡', '(♡ˊ艸ˋ♡)',
        '(〃ω〃)', '(灬ºωº灬)♡', '(⸝⸝ᵕᴗᵕ⸝⸝)', '(｡・//ε//・｡)'
    )
    'Raiva' = @(
        '(╯°□°）╯︵ ┻━┻', '(ノಠ益ಠ)ノ彡┻━┻', '(┛◉Д◉)┛彡┻━┻',
        '(╯ರ ~ ರ）╯︵ ┻━┻', '(╬ Ò﹏Ó)', '(งಠ益ಠ)ง', '(＃`Д´)',
        'ヽ(｀⌒´)ノ', 'ヽ(ಠ_ಠ)ノ', '٩(๑`^´๑)۶', '(๑•̀д•́๑)',
        '(╬ಠ益ಠ)', '(ノ｀Д´)ノ彡┻━┻', '(｀皿´＃)', '(＃｀д´)ﾉ',
        '(ಠ益ಠ)', '(‡▼益▼)', '凸(｀0´)凸', "(ง'̀-'́)ง"
    )
    'Confuso' = @(
        '¯\_(ツ)_/¯', '┐(￣ヘ￣)┌', '┐(︶▽︶)┌', '╮(￣_￣)╭',
        'ヽ(ー_ー )ノ', '(￣～￣;)', '(・_・ヾ', '(・・ ) ?', '(¬‿¬)',
        '(￢_￢)', '(¬ ¬ )', '(¬､¬)', '(눈_눈)', '( ͡° ͜ʖ ͡°)',
        '(・へ・)', '(◎_◎;)', '(•ิ_•ิ)?', '(⊙_◎)',
        '(๑•́ ₃ •̀๑)', '(・・;)ゞ', '( ˘•ω•˘ )?', '(•̀ω•́ ?)ゞ'
    )
    'Surpreso' = @(
        '(o_O)', '(⊙_⊙)', '(」°ロ°)」', '(°ロ°) !', '(O_O;)',
        '(ﾟДﾟ;)', '(」ﾟロﾟ)」', '(；￣Д￣)', '(・_・;)', '(￣ヘ￣)',
        '(⊙ｏ⊙)', '(゜ロ゜)', '(°△°|||)', 'Σ(°ロ°)',
        'w(°ｏ°)w', '(๑°ㅁ°๑)‼', 'Σ(ﾟДﾟ)', 'Σ(￣□￣)'
    )
    'Animais' = @(
        '(=^･ω･^=)', 'ฅ^•ﻌ•^ฅ', '(=｀ω´=)', '(=ＴェＴ=)', '(=^･^=)',
        '(=①ω①=)', '(=^-ω-^=)', '(ΦωΦ)', '(=^‥^=)', 'ฅ(＾・ω・＾ฅ)',
        '(•ㅅ•)', '(ᵔᴥᵔ)', 'ʕ•ᴥ•ʔ', 'ʕ￫ᴥ￩ʔ', 'ʕ •́؈•̀ ₎',
        '(◕ᴥ◕)', 'ʕっ•ᴥ•ʔっ', 'U・ᴥ・U',
        'ฅ(•ㅅ•❀)ฅ', "(ฅ'ω'ฅ)", '(=｀ェ´=)', 'U・ω・U',
        '▼・ᴥ・▼', '૮₍ ˶•⤙•˶ ₎ა', 'ʕง•ᴥ•ʔง', 'ʕ•́ᴥ•̀ʔ'
    )
    'Gestos e dança' = @(
        '(づ｡◕‿‿◕｡)づ', '(つ≧▽≦)つ', '(つ✧ω✧)つ', 'ლ(╹◡╹ლ)',
        '(☞ﾟヮﾟ)☞', '☜(ﾟヮﾟ☜)', '(☞ﾟ∀ﾟ)☞', '☜(⌒▽⌒)☞',
        '♪┏(・o･)┛♪', '└(＾＾)┐', '┌(＾＾)┘', 'ヾ(⌐■_■)ノ♪',
        'ヽ(´▽`)/', '(ﾉ◕ヮ◕)ﾉ*:･ﾟ✧', '(っ˘ω˘ς )',
        '(*￣▽￣)b', 'd(>_< )', 'ヾ(＾-＾)ノ', '(*≧▽≦)ﾉｼ))',
        'ヽ(•‿•)ノ', '♪(┌・。・)┌', '(￣ー￣)ｂ', 'ヽ(•ω•ゞ)'
    )
}
$script:categorizedKaomojis = @{}
foreach ($categoryFaces in $script:kaomojisByCategory.Values) {
    foreach ($face in $categoryFaces) {
        if ($script:kaomojis -notcontains $face) {
            $script:kaomojis += $face
        }
        $script:categorizedKaomojis[$face] = $true
    }
}

$script:dragStarts = @{}
$script:theme = @{
    Window = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(255, 242, 248))
    Surface = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(255, 255, 255))
    Chrome = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(255, 226, 238))
    Border = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(227, 183, 203))
    SoftBorder = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(240, 208, 222))
    Accent = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(177, 69, 117))
    AccentLight = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(255, 239, 246))
    Text = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(83, 52, 69))
    Muted = [System.Windows.Media.SolidColorBrush]::new([System.Windows.Media.Color]::FromRgb(145, 105, 125))
}
$script:theme.Gradient = [System.Windows.Media.LinearGradientBrush]::new()
$script:theme.Gradient.StartPoint = [System.Windows.Point]::new(0, 0)
$script:theme.Gradient.EndPoint = [System.Windows.Point]::new(0, 1)
$script:theme.Gradient.GradientStops.Add(
    [System.Windows.Media.GradientStop]::new(
        [System.Windows.Media.Color]::FromRgb(255, 255, 255),
        0
    )
)
$script:theme.Gradient.GradientStops.Add(
    [System.Windows.Media.GradientStop]::new(
        [System.Windows.Media.Color]::FromRgb(255, 250, 253),
        0.2
    )
)
$script:theme.Gradient.GradientStops.Add(
    [System.Windows.Media.GradientStop]::new(
        [System.Windows.Media.Color]::FromRgb(255, 245, 250),
        0.65
    )
)
$script:theme.Gradient.GradientStops.Add(
    [System.Windows.Media.GradientStop]::new(
        [System.Windows.Media.Color]::FromRgb(247, 228, 238),
        1
    )
)
$script:theme.CardBorder = [System.Windows.Media.LinearGradientBrush]::new()
$script:theme.CardBorder.StartPoint = [System.Windows.Point]::new(0, 0)
$script:theme.CardBorder.EndPoint = [System.Windows.Point]::new(0, 1)
$script:theme.CardBorder.GradientStops.Add(
    [System.Windows.Media.GradientStop]::new(
        [System.Windows.Media.Color]::FromRgb(255, 250, 253),
        0
    )
)
$script:theme.CardBorder.GradientStops.Add(
    [System.Windows.Media.GradientStop]::new(
        [System.Windows.Media.Color]::FromRgb(225, 182, 202),
        1
    )
)
$cardButtonTemplateXaml = @"
<ControlTemplate xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
                 xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
                 TargetType="{x:Type Button}">
    <Grid>
        <Border x:Name="CardBorder"
                Background="{TemplateBinding Background}"
                BorderBrush="{TemplateBinding BorderBrush}"
                BorderThickness="{TemplateBinding BorderThickness}"
                CornerRadius="3" />
        <Border Margin="4,3,4,0"
                Height="7"
                VerticalAlignment="Top"
                CornerRadius="2"
                IsHitTestVisible="False">
            <Border.Background>
                <LinearGradientBrush StartPoint="0,0" EndPoint="0,1">
                    <GradientStop Color="#DFFFFFFF" Offset="0" />
                    <GradientStop Color="#00FFFFFF" Offset="1" />
                </LinearGradientBrush>
            </Border.Background>
        </Border>
        <ContentPresenter Content="{TemplateBinding Content}"
                          ContentTemplate="{TemplateBinding ContentTemplate}"
                          ContentStringFormat="{TemplateBinding ContentStringFormat}"
                          HorizontalAlignment="{TemplateBinding HorizontalContentAlignment}"
                          VerticalAlignment="{TemplateBinding VerticalContentAlignment}"
                          Margin="{TemplateBinding Padding}"
                          RecognizesAccessKey="True" />
    </Grid>
    <ControlTemplate.Triggers>
        <Trigger Property="IsMouseOver" Value="True">
            <Setter TargetName="CardBorder" Property="Opacity" Value="0.9" />
        </Trigger>
        <Trigger Property="IsPressed" Value="True">
            <Setter TargetName="CardBorder" Property="Margin" Value="1,1,0,0" />
        </Trigger>
    </ControlTemplate.Triggers>
</ControlTemplate>
"@
$script:cardButtonTemplate = [System.Windows.Markup.XamlReader]::Parse($cardButtonTemplateXaml)

function ConvertTo-CuteText {
    param([string]$Text)

    return $Text.ToLowerInvariant().
        Replace("a", "ᥲ").
        Replace("c", "ᥴ").
        Replace("n", "ᥒ").
        Replace("o", "ο")
}

function Copy-Kaomoji {
    param([string]$Text)
    try {
        [System.Windows.Clipboard]::SetText($Text)
    }
    catch {
        [System.Windows.MessageBox]::Show(
            (ConvertTo-CuteText "Nao foi possivel copiar. Tente arrastar o kaomoji."),
            (ConvertTo-CuteText "Kaomojies"),
            [System.Windows.MessageBoxButton]::OK,
            [System.Windows.MessageBoxImage]::Warning
        ) | Out-Null
    }
}

function Show-Kaomojis {
    param([string]$Category = "Todos")

    $script:cardsPanel.Children.Clear()
    if ($Category -eq "Todos") {
        $source = $script:kaomojis
    }
    elseif ($Category -eq "Outros") {
        $source = @($script:kaomojis | Where-Object {
            -not $script:categorizedKaomojis.ContainsKey($_)
        })
    }
    else {
        $source = $script:kaomojisByCategory[$Category]
    }

    foreach ($face in $source) {
        $card = New-Object System.Windows.Controls.Button
        $card.Tag = $face
        $card.Content = $face
        $card.Margin = [System.Windows.Thickness]::new(6)
        $card.Width = 148
        $card.Height = 66
        $card.FontFamily = New-Object System.Windows.Media.FontFamily("Segoe UI")
        $card.FontSize = 21
        $card.Foreground = $script:theme.Text
        $card.Background = $script:theme.Gradient
        $card.BorderBrush = $script:theme.CardBorder
        $card.BorderThickness = [System.Windows.Thickness]::new(2)
        $card.Padding = [System.Windows.Thickness]::new(3, 5, 3, 3)
        $card.Template = $script:cardButtonTemplate
        $card.Cursor = [System.Windows.Input.Cursors]::Hand
        $card.Add_Click({
            Copy-Kaomoji -Text ([string]$this.Tag)
        })
        $card.Add_PreviewMouseLeftButtonDown({
            $script:dragStarts[$this] = $_.GetPosition($this)
        })
        $card.Add_PreviewMouseMove({
            if ($script:dragStarts.ContainsKey($this) -and
                $_.LeftButton -eq [System.Windows.Input.MouseButtonState]::Pressed) {
                $start = $script:dragStarts[$this]
                $position = $_.GetPosition($this)
                $dx = [Math]::Abs($position.X - $start.X)
                $dy = [Math]::Abs($position.Y - $start.Y)
                if ($dx -ge [System.Windows.SystemParameters]::MinimumHorizontalDragDistance -or
                    $dy -ge [System.Windows.SystemParameters]::MinimumVerticalDragDistance) {
                    $data = New-Object System.Windows.DataObject
                    $text = [string]$this.Tag
                    $data.SetText($text, [System.Windows.TextDataFormat]::UnicodeText)
                    $data.SetData([System.Windows.DataFormats]::Text, $text)
                    [System.Windows.DragDrop]::DoDragDrop(
                        $this,
                        $data,
                        [System.Windows.DragDropEffects]::Copy
                    ) | Out-Null
                    $script:dragStarts.Remove($this)
                }
            }
        })
        $card.Add_PreviewMouseLeftButtonUp({
            if ($script:dragStarts.ContainsKey($this)) {
                $script:dragStarts.Remove($this)
            }
        })
        $script:cardsPanel.Children.Add($card) | Out-Null
    }

    if (@($source).Count -eq 0) {
        $emptyMessage = New-Object System.Windows.Controls.TextBlock
        $emptyMessage.Text = ConvertTo-CuteText "Nenhum kaomoji encontrado."
        $emptyMessage.Margin = [System.Windows.Thickness]::new(12)
        $emptyMessage.FontSize = 15
        $emptyMessage.Foreground = $script:theme.Muted
        $script:cardsPanel.Children.Add($emptyMessage) | Out-Null
    }
}

$window = New-Object System.Windows.Window
$window.Title = ConvertTo-CuteText "Kaomojies"
$window.Width = 760
$window.Height = 660
$window.MinWidth = 500
$window.MinHeight = 440
$window.WindowStartupLocation = [System.Windows.WindowStartupLocation]::CenterScreen
$window.Background = $script:theme.Window
$window.FontFamily = New-Object System.Windows.Media.FontFamily("Tahoma")

$scriptDirectory = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($scriptDirectory)) {
    $scriptDirectory = (Get-Location).Path
}
$headerArtPath = Join-Path $scriptDirectory 'assets\konomi yuzuhara.png'
if (-not (Test-Path -LiteralPath $headerArtPath -PathType Leaf)) {
    throw "Imagem de cabecalho nao encontrada: $headerArtPath"
}
$windowIconPath = Join-Path $scriptDirectory 'assets\kaomojies.ico'
if (-not (Test-Path -LiteralPath $windowIconPath -PathType Leaf)) {
    throw "Icone da janela nao encontrado: $windowIconPath"
}
$iconStream = [System.IO.File]::OpenRead($windowIconPath)
try {
    $iconDecoder = [System.Windows.Media.Imaging.IconBitmapDecoder]::new(
        $iconStream,
        [System.Windows.Media.Imaging.BitmapCreateOptions]::None,
        [System.Windows.Media.Imaging.BitmapCacheOption]::OnLoad
    )
    $iconFrame = $iconDecoder.Frames |
        Where-Object { $_.PixelWidth -ge 32 } |
        Select-Object -First 1
    if ($null -eq $iconFrame) {
        throw "Nenhum quadro valido foi encontrado no icone: $windowIconPath"
    }
    $iconFrame.Freeze()
    $window.Icon = $iconFrame
}
finally {
    $iconStream.Dispose()
}

$layout = New-Object System.Windows.Controls.DockPanel
$layout.LastChildFill = $true

$browserBar = New-Object System.Windows.Controls.Border
$browserBar.Background = $script:theme.Gradient
$browserBar.BorderBrush = $script:theme.Border
$browserBar.BorderThickness = [System.Windows.Thickness]::new(0, 0, 0, 2)
$browserBar.Padding = [System.Windows.Thickness]::new(14, 8, 14, 8)
[System.Windows.Controls.DockPanel]::SetDock($browserBar, [System.Windows.Controls.Dock]::Top)
$browserBarContent = New-Object System.Windows.Controls.DockPanel
$browserDots = New-Object System.Windows.Controls.TextBlock
$browserDots.Text = "● ● ●"
$browserDots.FontSize = 11
$browserDots.Foreground = $script:theme.Border
$browserDots.Margin = [System.Windows.Thickness]::new(0, 0, 12, 0)
$browserDots.VerticalAlignment = [System.Windows.VerticalAlignment]::Center
$browserBarContent.Children.Add($browserDots) | Out-Null
$browserCaption = New-Object System.Windows.Controls.TextBlock
$browserCaption.Text = ConvertTo-CuteText "kaomojies — feito por ninfa"
$browserCaption.FontFamily = New-Object System.Windows.Media.FontFamily("Courier New")
$browserCaption.FontSize = 12
$browserCaption.Foreground = $script:theme.Accent
$browserCaption.VerticalAlignment = [System.Windows.VerticalAlignment]::Center
$browserBarContent.Children.Add($browserCaption) | Out-Null
$browserBar.Child = $browserBarContent

$header = New-Object System.Windows.Controls.StackPanel
$header.Margin = [System.Windows.Thickness]::new(26, 18, 26, 10)
[System.Windows.Controls.DockPanel]::SetDock($header, [System.Windows.Controls.Dock]::Top)
$heading = New-Object System.Windows.Controls.TextBlock
$heading.Text = ConvertTo-CuteText "Kaomojies"
$heading.FontFamily = New-Object System.Windows.Media.FontFamily("Georgia")
$heading.FontSize = 28
$heading.FontWeight = [System.Windows.FontWeights]::Bold
$heading.Foreground = $script:theme.Accent
$subheading = New-Object System.Windows.Controls.TextBlock
$subheading.Text = ConvertTo-CuteText " arraste um kaomoji para o texto ou clique para copiar "
$subheading.Margin = [System.Windows.Thickness]::new(0, 3, 0, 15)
$subheading.FontSize = 14
$subheading.Foreground = $script:theme.Muted
$header.Children.Add($heading) | Out-Null
$header.Children.Add($subheading) | Out-Null

$categoryBar = New-Object System.Windows.Controls.StackPanel
$categoryBar.Orientation = [System.Windows.Controls.Orientation]::Horizontal
$categoryBar.Margin = [System.Windows.Thickness]::new(26, 6, 26, 12)
$categoryBar.VerticalAlignment = [System.Windows.VerticalAlignment]::Center
[System.Windows.Controls.DockPanel]::SetDock($categoryBar, [System.Windows.Controls.Dock]::Top)
$categoryLabel = New-Object System.Windows.Controls.TextBlock
$categoryLabel.Text = ConvertTo-CuteText "♡ Categoria:"
$categoryLabel.FontSize = 14
$categoryLabel.Margin = [System.Windows.Thickness]::new(0, 0, 12, 0)
$categoryLabel.VerticalAlignment = [System.Windows.VerticalAlignment]::Center
$categoryLabel.Foreground = $script:theme.Accent
$script:categoryCombo = New-Object System.Windows.Controls.ComboBox
$script:categoryCombo.Width = 210
$script:categoryCombo.Height = 34
$script:categoryCombo.FontSize = 14
$script:categoryCombo.Background = $script:theme.Gradient
$script:categoryCombo.Foreground = $script:theme.Text
$script:categoryCombo.BorderBrush = $script:theme.Border
$script:categoryCombo.BorderThickness = [System.Windows.Thickness]::new(2)
$script:categoryCombo.VerticalContentAlignment = [System.Windows.VerticalAlignment]::Center
$categoryComboTemplateXaml = @"
<ControlTemplate xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
                 xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
                 TargetType="{x:Type ComboBox}">
    <Grid>
        <Grid.ColumnDefinitions>
            <ColumnDefinition />
            <ColumnDefinition Width="28" />
        </Grid.ColumnDefinitions>
        <Border Grid.ColumnSpan="2"
                Background="{TemplateBinding Background}"
                BorderBrush="{TemplateBinding BorderBrush}"
                BorderThickness="{TemplateBinding BorderThickness}" />
        <Border Grid.ColumnSpan="2"
                Background="#DFFFFFFF"
                Height="5"
                Margin="4,2,32,0"
                VerticalAlignment="Top"
                IsHitTestVisible="False" />
        <ContentPresenter Grid.Column="0"
                          Margin="8,2,2,2"
                          IsHitTestVisible="False"
                          Content="{TemplateBinding SelectionBoxItem}"
                          ContentTemplate="{TemplateBinding SelectionBoxItemTemplate}"
                          ContentTemplateSelector="{TemplateBinding ItemTemplateSelector}"
                          VerticalAlignment="Center"
                          HorizontalAlignment="Left" />
        <ToggleButton x:Name="ToggleButton"
                      Grid.Column="1"
                      Focusable="False"
                      Background="{TemplateBinding Background}"
                      IsChecked="{Binding Path=IsDropDownOpen, Mode=TwoWay, RelativeSource={RelativeSource TemplatedParent}}"
                      ClickMode="Press">
            <ToggleButton.Template>
                <ControlTemplate TargetType="{x:Type ToggleButton}">
                    <Border Background="{TemplateBinding Background}">
                        <Path Data="M 0 0 L 4 4 L 8 0 Z"
                              Fill="#FFB14575"
                              HorizontalAlignment="Center"
                              VerticalAlignment="Center" />
                    </Border>
                </ControlTemplate>
            </ToggleButton.Template>
        </ToggleButton>
        <Popup x:Name="Popup"
               Grid.ColumnSpan="2"
               Placement="Bottom"
               IsOpen="{TemplateBinding IsDropDownOpen}"
               AllowsTransparency="True"
               Focusable="False"
               PopupAnimation="Slide">
            <Border Background="{TemplateBinding Background}"
                    BorderBrush="{TemplateBinding BorderBrush}"
                    BorderThickness="{TemplateBinding BorderThickness}"
                    MaxHeight="{TemplateBinding MaxDropDownHeight}">
                <ScrollViewer Margin="2">
                    <ItemsPresenter KeyboardNavigation.DirectionalNavigation="Contained" />
                </ScrollViewer>
            </Border>
        </Popup>
    </Grid>
</ControlTemplate>
"@
$script:categoryCombo.Template = [System.Windows.Markup.XamlReader]::Parse($categoryComboTemplateXaml)
$categoryItemStyle = [System.Windows.Style]::new([System.Windows.Controls.ComboBoxItem])
$categoryItemStyle.Setters.Add(
    [System.Windows.Setter]::new(
        [System.Windows.Controls.Control]::BackgroundProperty,
        $script:theme.Gradient
    )
)
$categoryItemStyle.Setters.Add(
    [System.Windows.Setter]::new(
        [System.Windows.Controls.Control]::ForegroundProperty,
        $script:theme.Text
    )
)
$categoryItemStyle.Setters.Add(
    [System.Windows.Setter]::new(
        [System.Windows.Controls.Control]::PaddingProperty,
        [System.Windows.Thickness]::new(8, 5, 8, 5)
    )
)
$script:categoryCombo.ItemContainerStyle = $categoryItemStyle
$categories = @("Todos") + @($script:kaomojisByCategory.Keys) + @("Outros")
$script:categoryDisplayNames = @{}
foreach ($category in $categories) {
    $displayName = ConvertTo-CuteText $category
    $script:categoryDisplayNames[$displayName] = $category
    $script:categoryCombo.Items.Add($displayName) | Out-Null
}
$script:categoryCombo.SelectedIndex = 0
$categoryBar.Children.Add($categoryLabel) | Out-Null
$categoryBar.Children.Add($script:categoryCombo) | Out-Null

$topArea = New-Object System.Windows.Controls.Grid
$topArea.RowDefinitions.Add((New-Object System.Windows.Controls.RowDefinition))
$topArea.RowDefinitions.Add((New-Object System.Windows.Controls.RowDefinition))
[System.Windows.Controls.Grid]::SetRow($header, 0)
[System.Windows.Controls.Grid]::SetRow($categoryBar, 1)
$topArea.Children.Add($header) | Out-Null
$topArea.Children.Add($categoryBar) | Out-Null
$headerImage = New-Object System.Windows.Controls.Image
$headerImage.Width = 230
$headerImage.Height = 135
$headerImage.Margin = [System.Windows.Thickness]::new(0, 0, 20, 0)
$headerImage.Stretch = [System.Windows.Media.Stretch]::Uniform
$headerImage.HorizontalAlignment = [System.Windows.HorizontalAlignment]::Right
$headerImage.VerticalAlignment = [System.Windows.VerticalAlignment]::Bottom
$headerImage.IsHitTestVisible = $false
$headerImage.SetValue([System.Windows.Controls.Grid]::RowSpanProperty, 2)
$bitmap = New-Object System.Windows.Media.Imaging.BitmapImage
$bitmap.BeginInit()
$bitmap.UriSource = [System.Uri]::new($headerArtPath, [System.UriKind]::Absolute)
$bitmap.CacheOption = [System.Windows.Media.Imaging.BitmapCacheOption]::OnLoad
$bitmap.EndInit()
$bitmap.Freeze()
$headerImage.Source = $bitmap
$topArea.Children.Add($headerImage) | Out-Null
[System.Windows.Controls.DockPanel]::SetDock($topArea, [System.Windows.Controls.Dock]::Top)

$scroll = New-Object System.Windows.Controls.ScrollViewer
$scroll.Margin = [System.Windows.Thickness]::new(20, 0, 20, 8)
$scroll.Background = $script:theme.Surface
$scroll.VerticalScrollBarVisibility = [System.Windows.Controls.ScrollBarVisibility]::Auto
$scrollBarTemplateXaml = @"
<ControlTemplate xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
                 xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
                 TargetType="{x:Type ScrollBar}">
    <Grid Background="{TemplateBinding Background}">
        <Track x:Name="PART_Track"
               Orientation="{TemplateBinding Orientation}"
               IsDirectionReversed="True">
            <Track.DecreaseRepeatButton>
                <RepeatButton Command="{x:Static ScrollBar.PageUpCommand}"
                              Opacity="0"
                              Focusable="False" />
            </Track.DecreaseRepeatButton>
            <Track.Thumb>
                <Thumb Background="{TemplateBinding Background}"
                       BorderBrush="#FFE7BED0"
                       BorderThickness="1"
                       MinHeight="34">
                    <Thumb.Template>
                        <ControlTemplate TargetType="{x:Type Thumb}">
                            <Border Background="{TemplateBinding Background}"
                                    BorderBrush="{TemplateBinding BorderBrush}"
                                    BorderThickness="{TemplateBinding BorderThickness}"
                                    CornerRadius="8"
                                    Margin="2" />
                        </ControlTemplate>
                    </Thumb.Template>
                </Thumb>
            </Track.Thumb>
            <Track.IncreaseRepeatButton>
                <RepeatButton Command="{x:Static ScrollBar.PageDownCommand}"
                              Opacity="0"
                              Focusable="False" />
            </Track.IncreaseRepeatButton>
        </Track>
    </Grid>
</ControlTemplate>
"@
$scrollBarStyle = [System.Windows.Style]::new([System.Windows.Controls.Primitives.ScrollBar])
$scrollBarStyle.Setters.Add(
    [System.Windows.Setter]::new(
        [System.Windows.FrameworkElement]::WidthProperty,
        [double]16
    )
)
$scrollBarStyle.Setters.Add(
    [System.Windows.Setter]::new(
        [System.Windows.Controls.Control]::BackgroundProperty,
        $script:theme.AccentLight
    )
)
$scrollBarStyle.Setters.Add(
    [System.Windows.Setter]::new(
        [System.Windows.Controls.Control]::TemplateProperty,
        [System.Windows.Markup.XamlReader]::Parse($scrollBarTemplateXaml)
    )
)
$scroll.Resources.Add([System.Windows.Controls.Primitives.ScrollBar], $scrollBarStyle)
$script:cardsPanel = New-Object System.Windows.Controls.WrapPanel
$script:cardsPanel.HorizontalAlignment = [System.Windows.HorizontalAlignment]::Center
$script:cardsPanel.Background = $script:theme.Surface
$scroll.Content = $script:cardsPanel

$layout.Children.Add($browserBar) | Out-Null
$layout.Children.Add($topArea) | Out-Null
$layout.Children.Add($scroll) | Out-Null
$innerFrame = New-Object System.Windows.Controls.Border
$innerFrame.Background = $script:theme.Surface
$innerFrame.BorderBrush = $script:theme.SoftBorder
$innerFrame.BorderThickness = [System.Windows.Thickness]::new(1)
$innerFrame.Child = $layout
$outerFrame = New-Object System.Windows.Controls.Border
$outerFrame.Background = $script:theme.Chrome
$outerFrame.BorderBrush = $script:theme.Border
$outerFrame.BorderThickness = [System.Windows.Thickness]::new(3)
$outerFrame.Padding = [System.Windows.Thickness]::new(3)
$outerFrame.Margin = [System.Windows.Thickness]::new(10)
$outerFrame.Child = $innerFrame
$window.Content = $outerFrame

$script:categoryCombo.Add_SelectionChanged({
    $displayName = [string]$this.SelectedItem
    if ($script:categoryDisplayNames.ContainsKey($displayName)) {
        Show-Kaomojis -Category $script:categoryDisplayNames[$displayName]
    }
})

Show-Kaomojis -Category "Todos"
$window.ShowDialog() | Out-Null
