#!/bin/bash

# Nombre de tu organización de GitHub
# ¡Importante! Reemplaza 'IngSoft-FIS-2025-2' con el nombre de tu organización
ORG_NAME="IngSoft-FIS-2025-2"

# Archivo de texto que contiene los nombres de usuario, uno por línea
USERS_FILE="usuarios.txt"

# --- Comienza el script ---
echo "Iniciando proceso de invitaciones para la organización: $ORG_NAME"
echo "--------------------------------------------------------"

# Verificar que el archivo de usuarios exista
if [ ! -f "$USERS_FILE" ]; then
	    echo "Error: El archivo '$USERS_FILE' no se encontró."
	        echo "Por favor, créalo y añade los nombres de usuario."
		    exit 1
fi

# Bucle para leer cada nombre de usuario del archivo
while read -r USERNAME; do
	    # Omitir líneas vacías
	        if [ -z "$USERNAME" ]; then
			        continue
				    fi
				        USERNAME="${USERNAME//$'\r'/}"
				        echo "-> Procesando usuario: $USERNAME"

					    # Paso 1: Obtener el ID numérico del usuario desde la API de GitHub
					        # El 2>/dev/null evita mostrar errores en la terminal si el usuario no existe
						    USER_ID=$(gh api users/"$USERNAME" -q '.id' 2>/dev/null)

						        # Verificar si la obtención del ID fue exitosa
							    if [ -z "$USER_ID" ]; then
								            echo "   [ERROR] No se pudo obtener el ID para '$USERNAME'. El usuario no existe o hay un problema de conexión."
									            continue
										        fi

											    # Paso 2: Generar el archivo JSON de la invitación
											        # Se usa un nombre único para el archivo para evitar conflictos
												    INVITATION_JSON_FILE="invitacion_$USERNAME.json"
												        cat > "$INVITATION_JSON_FILE" << EOF
													{
														  "invitee_id": $USER_ID,
														    "role": "direct_member"
													    }
EOF

													        # Paso 3: Enviar la invitación usando el archivo JSON generado
														    gh api --method POST \
														          --header "Accept: application/vnd.github.v3+json" \
															        orgs/$ORG_NAME/invitations \
																      --input "$INVITATION_JSON_FILE"

																          # Verificar el resultado del comando 'gh api'
																	      if [ $? -eq 0 ]; then
																	              echo "   [ÉXITO] Invitación enviada correctamente para $USERNAME."
																		              # Limpiar el archivo JSON temporal después de una invitación exitosa
																			              rm "$INVITATION_JSON_FILE"
																				          else
																					          echo "   [ERROR] Fallo al enviar la invitación para $USERNAME. Revisa el mensaje de error de GitHub."
																						          # Si el comando falló, no se borra el archivo JSON para que puedas revisarlo
																							      fi
																							          echo "--------------------------------------------------------"

																							  done < "$USERS_FILE"

																							  echo "Proceso finalizado."
