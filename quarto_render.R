system("cd ~/motionlab-quarto; git pull")
Sys.sleep(15)

quarto::quarto_render()

Sys.sleep(30)
system("cd ~/motionlab-quarto; git add *")
system("cd ~/motionlab-quarto; git commit -m 'Update motionlab site.'")
system("cd ~/motionlab-quarto; git push origin main")
