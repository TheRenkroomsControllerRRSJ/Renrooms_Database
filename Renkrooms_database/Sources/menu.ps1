Add-Type -AssemblyName System.Windows.Forms

$form = New-Object System.Windows.Forms.Form
$form.Text = "Renkrooms Database"
$form.Width = 300
$form.Height = 200

# İNDEKS BUTONU
$button1 = New-Object System.Windows.Forms.Button
$button1.Text = "Indeks"
$button1.Width = 200
$button1.Top = 20
$button1.Left = 40
$button1.Add_Click({
    Start-Process "Sources\index.html"
})

# EXECUTE BUTONU
$button2 = New-Object System.Windows.Forms.Button
$button2.Text = "Executor"
$button2.Width = 200
$button2.Top = 60
$button2.Left = 40
$button2.Add_Click({
    Start-Process "Sources\executor.html"
})

# KAPAT BUTONU
$button3 = New-Object System.Windows.Forms.Button
$button3.Text = "Kapat"
$button3.Width = 200
$button3.Top = 100
$button3.Left = 40
$button3.Add_Click({
    $form.Close()
})

$form.Controls.Add($button1)
$form.Controls.Add($button2)
$form.Controls.Add($button3)

$form.ShowDialog()