/*
  Warnings:

  - You are about to drop the `Rol` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `User` table. If the table is not empty, all the data it contains will be lost.

*/
-- CreateEnum
CREATE TYPE "Emociones" AS ENUM ('mal', 'normal', 'bien');

-- DropForeignKey
ALTER TABLE "public"."User" DROP CONSTRAINT "User_user_rol_id_fkey";

-- DropTable
DROP TABLE "public"."Rol";

-- DropTable
DROP TABLE "public"."User";

-- CreateTable
CREATE TABLE "Estado" (
    "id" INTEGER NOT NULL,
    "fecha" DATE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "emocion" "Emociones" NOT NULL DEFAULT 'mal'
);

-- CreateIndex
CREATE UNIQUE INDEX "Estado_id_key" ON "Estado"("id");
