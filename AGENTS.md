# Instruções do projeto

## Antes de começar

1. Leia o [MEMORY.md](MEMORY.md) da raiz, quando existir. Ele registra o estado confirmado do Pearl Miner, as decisões, as verificações já executadas e as pendências. Use-o para retomar o trabalho.
2. Leia o [MAP.md](MAP.md) da raiz, quando existir. Ele descreve a organização do projeto e indica onde rastrear a inicialização, os perfis de mineração, os downloads, a imagem Docker e o pipeline.
3. Siga os links do mapa geral até o `MAP.md` mais próximo do código afetado, quando existir. Confirme nos scripts e nas configurações atuais os fluxos e contratos dos quais a mudança depende.
4. Consulte o [TODO.md](TODO.md) da raiz, quando existir, para identificar pendências relacionadas à tarefa.

Se algum desses arquivos estiver ausente, prossiga com os scripts e as configurações atuais. Identifique hipóteses e pendências como tais.

### Pontos de partida no Pearl Miner

- Comece por [ligar_miner.sh](ligar_miner.sh) para rastrear a inicialização no host. O script tenta baixar a imagem `latest` do Harbor e usa a tag local se o download falhar. Em seguida, configura a GPU, recria o contêiner `pearl-miner`, carrega as funções de [miners/](miners/) e chama o perfil selecionado. Os argumentos de entrada são o algoritmo e a versão do minerador, nessa ordem.
- Siga a função do perfil em [miners/](miners/) para localizar a seleção do algoritmo, os parâmetros da GPU e a chamada a `docker run`. Confira o comando e a ordem dos argumentos passados ao contêiner. No Fl4shMiner, [miners/fl4shminer.sh](miners/fl4shminer.sh) chama [.docker/run/fl4shminer.sh](.docker/run/fl4shminer.sh), que carrega [.docker/downloads/fl4shminer.sh](.docker/downloads/fl4shminer.sh). Outros perfis podem montar o comando no próprio script ou usar uma imagem externa.
- Consulte [build.sh](build.sh) para o build e a publicação no Harbor, e [.docker/image.sh](.docker/image.sh) para a referência compartilhada da imagem. O [Dockerfile](Dockerfile) descreve a imagem base, as dependências, o usuário de execução e os caminhos dos scripts no contêiner. O [workflow](.github/workflows/docker-image.yml) valida o build em pull requests e publica a imagem em pushes para `master`.
- Consulte [desligar_miner.sh](desligar_miner.sh) para rastrear a parada do contêiner e a restauração dos clocks e do limite de potência da GPU. A opção `--docker-prune` também remove recursos Docker não utilizados no host.
- Consulte o [readme.md](readme.md) para os requisitos e as orientações de uso. Confirme nos scripts os nomes dos arquivos, os argumentos e os valores padrão vigentes.

### Validação

- Use `bash -n` nos scripts alterados para validar a sintaxe sem executá-los. Para mudanças na imagem ou nos arquivos copiados para ela, valide a construção com `docker build` quando o ambiente permitir.
- Antes de executar os scripts de inicialização ou parada, verifique os efeitos no host. Eles alteram parâmetros da GPU com `sudo nvidia-smi` e removem ou param o contêiner `pearl-miner`. Use um ambiente apropriado para validar a execução com GPU e registre o alcance dos testes realizados.

## Antes de concluir

- Atualize o [readme.md](readme.md) sempre que a mudança afetar os requisitos, a instalação, a configuração ou o uso do projeto. Revise os comandos, argumentos, valores padrão, exemplos e perfis de mineração afetados e confirme que a documentação corresponde ao comportamento atual.
- Atualize o `MEMORY.md` da raiz com as decisões relevantes, os pontos de entrada afetados, as verificações executadas e o que ficou pendente. Crie-o se ainda não existir. Mantenha o resumo atual e preserve o histórico das decisões.
- Atualize o `MAP.md` mais próximo do código quando mudar um fluxo, contrato, dependência ou ponto de entrada. Descreva como a operação funciona e em quais arquivos ela é implementada. Crie os mapas necessários e adicione links a eles no mapa geral ou no mapa do módulo correspondente.
- Se a mudança afetar o estado do trabalho e o funcionamento do sistema, atualize a memória e o mapa. Ao alterar os argumentos de um minerador, por exemplo, registre a decisão e a validação na memória e documente no mapa como os argumentos passam do host ao contêiner.
- Registre no [TODO.md](TODO.md) os trabalhos adiados e os casos que exigem mudanças maiores. Crie o arquivo se houver pendências a registrar. Indique os arquivos ou fluxos envolvidos e marque cada item como concluído após validar a mudança correspondente.
