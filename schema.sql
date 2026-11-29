-- Schema exported from Anela.
-- DDL only: no rows, no roles, no grants, no connection string.
-- 1 table, 0 functions, 0 views and 0 triggers in schema "public".
-- Its table rules name the roles anonymous and authenticated: create them first where they do not exist.
SET check_function_bodies = false;

CREATE EXTENSION IF NOT EXISTS "pg_session_jwt";

CREATE TABLE "profiles" ("user_id" text NOT NULL, "api_key" text NOT NULL, "device_name" text, "created_at" timestamp with time zone NOT NULL DEFAULT now(), "updated_at" timestamp with time zone NOT NULL DEFAULT now(), CONSTRAINT "profiles_api_key_key" UNIQUE (api_key), CONSTRAINT "profiles_pkey" PRIMARY KEY (user_id));

ALTER TABLE "profiles" ENABLE ROW LEVEL SECURITY;

CREATE POLICY "profiles_delete" ON "profiles" AS PERMISSIVE FOR DELETE TO "authenticated" USING ((user_id = auth.user_id()));

CREATE POLICY "profiles_insert" ON "profiles" AS PERMISSIVE FOR INSERT TO "authenticated" WITH CHECK ((user_id = auth.user_id()));

CREATE POLICY "profiles_select" ON "profiles" AS PERMISSIVE FOR SELECT TO "authenticated" USING ((user_id = auth.user_id()));

CREATE POLICY "profiles_update" ON "profiles" AS PERMISSIVE FOR UPDATE TO "authenticated" USING ((user_id = auth.user_id())) WITH CHECK ((user_id = auth.user_id()));
