*** Settings ***
Documentation    Entando com usuário e validando token
Resource         ../resource/resourceGeral.resource
Library          RequestsLibrary
Library          Collections
Library          String
Library          OperatingSystem

# 1°- Tipo de teste: Funcional -> Caminho feliz (happy path)
*** Keywords ***
Entrar com usuário sysadmin
    ${body}             Create Dictionary     mail=${mail}    password=${password}
    #Log                 ${body}
    Criar Sessão       
    ${resposta}         POST On Session       alias=chips     url=/login    json=${body}    expected_status=200 
    #Log To Console      ${resposta.json()}
    #Log                 ${statusresposta.json()["token"]}
    Status Should Be    200                   ${resposta}
    #RETURN              ${statusresposta.json()["token"]}




# 2°- Tipo de testes: Validação/funcionais -> Cenários alternativos (Alternative Paths)
Entrar com usuário sysadmin email em branco
    ${body}              Create Dictionary    mail=           password=${password}
    #Log                  ${body}
    Criar Sessão      
    ${resposta}          POST On Session      alias=chips     url=/login    json=${body}    expected_status=400
    #Log                  ${resposta.json()}
    Status Should Be                   400       ${resposta}
    Should Be Equal As Strings         ${resposta.json()['mail']}        O campo e-mail é obrigatório.

Entrar com usuário sysadmin email incorreto
    ${body}               Create Dictionary   mail=email_incorreto@qacoders.com            password=${password}
    #Log                   ${body}
    Criar Sessão      
    ${resposta}           POST On Session     alias=chips        url=/login    json=${body}    expected_status=400
    #Log                   ${resposta.json()}
    Status Should Be                   400       ${resposta}
    Should Be Equal As Strings         ${resposta.json()['alert']}       E-mail ou senha informados são inválidos.

Entrar com usuário sysadmin senha em branco
    ${body}                Create Dictionary   mail=${mail}      password=
    #Log                    ${body}
    Criar Sessão
    ${resposta}            POST On Session     alias=chips       url=/login    json=${body}    expected_status=400 
    #Log                    ${resposta.json()}
    Status Should Be                   400       ${resposta}
    Should Be Equal As Strings         ${resposta.json()['password']}    O campo senha é obrigatório.

Entrar com usuário sysadmin senha incorreta
    ${body}                Create Dictionary   mail=${mail}      password=1234@Teste
    #Log                    ${body}
    Criar Sessão
    ${resposta}            POST On Session     alias=chips       url=/login    json=${body}    expected_status=400
    #Log                    ${resposta.json()}
    Status Should Be                   400       ${resposta}
    Should Be Equal As Strings         ${resposta.json()['alert']}       E-mail ou senha informados são inválidos.