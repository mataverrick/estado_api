-- AlterTable
CREATE SEQUENCE estado_id_seq;
ALTER TABLE "Estado" ALTER COLUMN "id" SET DEFAULT nextval('estado_id_seq'),
ADD CONSTRAINT "Estado_pkey" PRIMARY KEY ("id");
ALTER SEQUENCE estado_id_seq OWNED BY "Estado"."id";

-- DropIndex
DROP INDEX "public"."Estado_id_key";
