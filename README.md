Registro (sign up)
POST /api/v1/auth

BODY
{
    "email": "email@email.com",
    "password": "password123",
    "password_confirmation": "password123"
}

RESPONSE

{
    "status": "success",
    "data": {
        "id": 1,
        "name": null,
        "last_name": null,
        "username": null,
        "image": null,
        "email": "email@email.com",
        "provider": "email",
        "uid": "email@email.com",
        "allow_password_change": false,
        "created_at": "2025-10-29T16:38:17.710Z",
        "updated_at": "2025-10-29T16:38:17.710Z"
    }
}


Inicia sesión del usuario y devuelve los encabezados de autenticación (access-token, client, uid).
POST /api/v1/auth/sign_in

BODY
{
    "email": "email@email.com",
    "password": "password123"
}

RESPONSE
{
    "data": {
        "email": "email@email.com",
        "provider": "email",
        "uid": "email@email.com",
        "id": 1,
        "name": null,
        "last_name": null,
        "username": null,
        "image": null,
        "allow_password_change": false
    }
}


Cierre de sesión (sign out)
DELETE /api/v1/auth/sign_out

RESPONSE


Renovación de sesión (token refresh)
GET /api/v1/auth/validate_token

RESPONSE

{
    "success": true,
    "data": {
        "id": 1,
        "name": null,
        "last_name": null,
        "username": null,
        "image": null,
        "email": "email@email.com",
        "provider": "email",
        "uid": "email@email.com",
        "allow_password_change": false
    }
}


Recuperar contraseña (password reset)

Solicitar correo de reseteo:
POST /api/v1/auth/password

BODY
{
    "email": "email@email.com",
    "redirect_url": "http://0.0.0.0:3000"
}

RESPONSE
{
    "success": true,
    "message": "An email has been sent to 'email@email.com' containing instructions for resetting your password."
}

Actualizar contraseña usando el token recibido:
PUT /api/v1/auth/password

BODY
{
    "password": "password123",
    "password_confirmation": "password123"
}

RESPONSE
{
    "success": true,
    "data": {
        "email": "email@email.com",
        "provider": "email",
        "uid": "email@email.com",
        "id": 1,
        "name": null,
        "last_name": null,
        "username": null,
        "image": null,
        "allow_password_change": false,
        "created_at": "2025-10-29T16:38:17.710Z",
        "updated_at": "2025-10-29T17:16:13.499Z"
    },
    "message": "Your password has been successfully updated."
}


Actualizar perfil autenticado
PUT /api/v1/auth

BODY
{
    "user": {
        "name": "New Name",
        "last_name": "New Last Name"
    }
}

RESPONSE
{
    "status": "success",
    "data": {
        "name": "New Name",
        "last_name": "New Last Name",
        "email": "email@email.com",
        "provider": "email",
        "uid": "email@email.com",
        "id": 1,
        "username": null,
        "image": null,
        "allow_password_change": false,
        "created_at": "2025-10-29T16:38:17.710Z",
        "updated_at": "2025-10-29T18:45:09.295Z"
    }
}


Eliminar cuenta
DELETE /api/v1/auth

RESPONSE

Ver correos (visitar)
/letter_opener