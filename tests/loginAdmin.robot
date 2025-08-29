*** Settings ***
Resource        ../resource/resourceGeral.resource
Resource        ../resource/loginAdmin.resource


*** Test Cases ***
CT01 - Login Admin (201)
    Entrar com usuário sysadmin

CT02 - Entrar com usuário sysadmin email em branco (400)
    Entrar com usuário sysadmin email em branco

CT03 -Entrar com usuário sysadmin email incorreto (400)
    Entrar com usuário sysadmin email incorreto

CT04 -Entrar com usuário sysadmin senha em branco (400)
    Entrar com usuário sysadmin senha em branco

CT05 -Entrar com usuário sysadmin senha incorreta (400)
    Entrar com usuário sysadmin senha incorreta