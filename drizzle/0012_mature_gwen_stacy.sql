CREATE TABLE "order_email_resends" (
	"id" uuid PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"order_id" text NOT NULL,
	"kind" text NOT NULL,
	"recipient_email" text NOT NULL,
	"sent_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "order_email_resends_kind_chk" CHECK ("order_email_resends"."kind" IN ('placed', 'delivered'))
);
--> statement-breakpoint
ALTER TABLE "order_email_resends" ADD CONSTRAINT "order_email_resends_order_id_orders_id_fk" FOREIGN KEY ("order_id") REFERENCES "public"."orders"("id") ON DELETE cascade ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "order_email_resends_order_kind_sent_idx" ON "order_email_resends" USING btree ("order_id","kind","sent_at" DESC NULLS LAST);