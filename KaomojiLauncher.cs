using System;
using System.Diagnostics;
using System.IO;
using System.Reflection;
using System.Windows.Forms;

internal static class KaomojiLauncher
{
    [STAThread]
    private static int Main()
    {
        try
        {
            string appDirectory = Path.Combine(
                Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData),
                "Kaomojies",
                "app");
            string assetDirectory = Path.Combine(appDirectory, "assets");
            string scriptPath = Path.Combine(appDirectory, "Kaomoji.ps1");
            string imagePath = Path.Combine(assetDirectory, "konomi yuzuhara.png");
            string iconPath = Path.Combine(assetDirectory, "kaomojies.ico");

            Directory.CreateDirectory(assetDirectory);
            ExtractResource("Kaomoji.ps1", scriptPath);
            ExtractResource("assets.konomi-yuzuhara.png", imagePath);
            ExtractResource("assets.kaomojies.ico", iconPath);

            string powershellPath = Path.Combine(
                Environment.GetFolderPath(Environment.SpecialFolder.Windows),
                "System32",
                "WindowsPowerShell",
                "v1.0",
                "powershell.exe");
            if (!File.Exists(powershellPath))
            {
                throw new FileNotFoundException("Windows PowerShell was not found.", powershellPath);
            }

            ProcessStartInfo startInfo = new ProcessStartInfo();
            startInfo.FileName = powershellPath;
            startInfo.Arguments =
                "-NoLogo -NoProfile -STA -ExecutionPolicy Bypass -WindowStyle Hidden -File \"" +
                scriptPath +
                "\"";
            startInfo.WorkingDirectory = appDirectory;
            startInfo.UseShellExecute = false;
            startInfo.CreateNoWindow = true;
            startInfo.WindowStyle = ProcessWindowStyle.Hidden;

            if (Process.Start(startInfo) == null)
            {
                throw new InvalidOperationException("Windows PowerShell could not be started.");
            }

            return 0;
        }
        catch (Exception error)
        {
            MessageBox.Show(
                "The app could not be started.\r\n\r\n" + error.Message,
                "Kaomojies",
                MessageBoxButtons.OK,
                MessageBoxIcon.Error);
            return 1;
        }
    }

    private static void ExtractResource(string resourceName, string destinationPath)
    {
        using (Stream resource = Assembly.GetExecutingAssembly().GetManifestResourceStream(resourceName))
        {
            if (resource == null)
            {
                throw new InvalidOperationException("Embedded app resource is missing: " + resourceName);
            }

            using (FileStream destination = new FileStream(
                destinationPath,
                FileMode.Create,
                FileAccess.Write,
                FileShare.None))
            {
                resource.CopyTo(destination);
            }
        }
    }
}
