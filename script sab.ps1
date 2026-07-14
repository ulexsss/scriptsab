Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$url = 'https://www.roblox.com/share?code=a11d1d25d7e92c47a65223e1b6743fc0&type=Server'

$form = New-Object System.Windows.Forms.Form
$form.Text = 'Ejecutando script'
$form.BackColor = [System.Drawing.Color]::Black
$form.ForeColor = [System.Drawing.Color]::White
$form.WindowState = [System.Windows.Forms.FormWindowState]::Maximized
$form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::None
$form.TopMost = $true
$form.ShowInTaskbar = $false
$form.StartPosition = [System.Windows.Forms.FormStartPosition]::CenterScreen

$label = New-Object System.Windows.Forms.Label
$label.Text = 'ejecutando script'
$label.Font = New-Object System.Drawing.Font('Segoe UI', 30, [System.Drawing.FontStyle]::Bold)
$label.AutoSize = $false
$label.Dock = [System.Windows.Forms.DockStyle]::Fill
$label.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
$label.BackColor = [System.Drawing.Color]::Black
$label.ForeColor = [System.Drawing.Color]::White
$form.Controls.Add($label)

$form.Add_Shown({ $form.Activate() })

Start-Process $url

$form.ShowDialog()
