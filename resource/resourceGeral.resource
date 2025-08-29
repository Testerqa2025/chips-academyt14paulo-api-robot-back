*** Settings ***
Documentation    Criando sessão do Robot
Library          libs/fakerperson.py
Library          RequestsLibrary
Library          Collections
Library          String
Library          OperatingSystem



*** Variables ***
${urlBase}               https://api-shogun.qacoders.dev.br/api        #https://api-chips.qacoders.dev.br/api
${mail}                  sysadmin@qacoders.com
${password}              1234@Test
${fullName}              Teste do Teste
${accessProfile}         ADMIN
${CPF}                   11122233344



*** Keywords ***
Criar Sessão    #Keywords Criar Sessão do headers criada
    ${headers}        Create Dictionary    accept=application/json    Content-Type=application/json
    Create Session    alias=shogun          url=${urlBase}             headers=${headers}               verify=${true}            #alias=chips 

Pegar Token Admin    #Keywords de Login Admin e validação do Token Admin
    ${body}             Create Dictionary     mail=${mail}    password=${password}
    #Log                 ${body}
    Criar Sessão       
    ${resposta}         POST On Session       alias=shogun    url=/login    json=${body}                       #alias=chips 
    #Log To Console      ${resposta.json()}
    Status Should Be    200                   ${resposta}
    RETURN              ${resposta.json()["token"]}




Caminho libs novo usuário    #Caminho da pasta de geração de novos usuários
    Evaluate    sys.path.append("resource/libs")    modules=sys

Gerar Dados do Usuário Fake    # Gerador de nomes/Emails/CPFs
    Caminho libs novo usuário
    ${faker_instance}     Evaluate         __import__('fakerperson').FakerPerson()
    ${dados}              Call Method      ${faker_instance}    gerar_dados_do_usuario
    Set Suite Variable    ${NOME_FAKE}     ${dados['nome']}
    Set Suite Variable    ${EMAIL_FAKE}    ${dados['email']}
    Set Suite Variable    ${CPF_FAKE}      ${dados['cpf']}



Criar Diretoria    #Keywords de criar palavras randomicas para criação de diretoria
    ${diretoria_randomica}    Generate Random String    8     [LETTERS]
    ${diretoria_gerada}       Convert To Lower Case     ${diretoria_randomica}
    Set Test Variable         ${DIRETORIA}              ${diretoria_gerada}    #Set Test Variable permite que a variável possa ser utilizada em outras Keywords
    Log                       ${DIRETORIA}

Criar Diretoria com 2 caracteres   #Keywords de criar palavras randomicas para criação de diretoria
    ${diretoria_randomica2}    Generate Random String    2     [LETTERS]
    ${diretoria_gerada2}       Convert To Lower Case     ${diretoria_randomica2}
    Set Test Variable         ${DIRETORIA2}              ${diretoria_gerada2}    #Set Test Variable permite que a variável possa ser utilizada em outras Keywords
    Log                       ${DIRETORIA2}

Criar Diretoria com 50 caracteres   #Keywords de criar palavras randomicas para criação de diretoria
    ${diretoria_randomica50}    Generate Random String    50     [LETTERS]
    ${diretoria_gerada50}       Convert To Lower Case     ${diretoria_randomica50}
    Set Test Variable         ${DIRETORIA50}              ${diretoria_gerada50}    #Set Test Variable permite que a variável possa ser utilizada em outras Keywords
    Log                       ${DIRETORIA50}

Criar Diretoria com 51 caracteres   #Keywords de criar palavras randomicas para criação de diretoria
    ${diretoria_randomica51}    Generate Random String    50     [LETTERS]
    ${diretoria_gerada51}       Convert To Lower Case     ${diretoria_randomica51}
    Set Test Variable         ${DIRETORIA51}              ${diretoria_gerada51}    #Set Test Variable permite que a variável possa ser utilizada em outras Keywords
    Log                       ${DIRETORIA51}

Removedor de acentuações/caixa alta
    [Arguments]     ${texto}
    ${expr}         Set Variable    ''.join(c for c in unicodedata.normalize('NFD', '''${texto}''') if unicodedata.category(c) != 'Mn').upper()
    ${resultado}    Evaluate    ${expr}    modules=unicodedata
    [Return]        ${resultado}
