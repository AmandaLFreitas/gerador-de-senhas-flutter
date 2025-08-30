# Gerador de Senhas Automático (Projeto de Faculdade)

Este é um aplicativo simples desenvolvido em Flutter como parte de uma atividade acadêmica. O objetivo é criar senhas seguras e determinísticas a partir da combinação de um serviço e uma frase secreta.

### Funcionalidades

* Gera uma senha única combinando o nome de um serviço e uma frase-secreta.
* Permite escolher o tamanho da senha (entre 8 e 32 caracteres).
* Copia a senha gerada para a área de transferência com um clique.
* Usa algoritmos de hash para garantir a segurança.

---

### Detalhes Técnicos (Para Avaliação)

* **Campos de Entrada:** A interface solicita um **Serviço/Site**, uma **Frase-base secreta**, o **Tamanho da senha** (usando um `Slider`) e a seleção do **Algoritmo de hash** (usando um `Dropdown`).

* **Algoritmos Disponíveis:** Foram implementados os algoritmos **MD5** e **SHA-1** (para fins de estudo) e o **SHA-256**, que é o padrão recomendado por ser mais seguro.

* **Decisões de Design:**
    * **Geração Determinística:** A senha é gerada a partir dos dados de entrada, não de forma aleatória. Assim, a mesma combinação de serviço e frase-base sempre resulta na mesma senha, eliminando a necessidade de salvá-la.
    * **Interface Simples:** O design foi focado em um fluxo de usuário direto: preencher os campos, gerar a senha e copiá-la.
    * **Privacidade:** Todo o processamento é feito localmente no dispositivo. Nenhuma informação é salva ou enviada.