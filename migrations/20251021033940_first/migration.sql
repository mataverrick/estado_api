-- CreateTable
CREATE TABLE "User" (
    "user_id" SERIAL NOT NULL,
    "name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(120),
    "email" VARCHAR(150) NOT NULL,
    "password" VARCHAR(255) NOT NULL,
    "creation_date" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "user_rol_id" INTEGER NOT NULL,

    CONSTRAINT "User_pkey" PRIMARY KEY ("user_id")
);

-- CreateTable
CREATE TABLE "Rol" (
    "rol_id" SERIAL NOT NULL,
    "rol_name" CHAR(1) NOT NULL,

    CONSTRAINT "Rol_pkey" PRIMARY KEY ("rol_id")
);

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- CreateIndex
CREATE UNIQUE INDEX "Rol_rol_name_key" ON "Rol"("rol_name");

-- AddForeignKey
ALTER TABLE "User" ADD CONSTRAINT "User_user_rol_id_fkey" FOREIGN KEY ("user_rol_id") REFERENCES "Rol"("rol_id") ON DELETE RESTRICT ON UPDATE CASCADE;
