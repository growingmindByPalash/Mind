CREATE TABLE "assessment_questions" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"assessment_type_id" varchar NOT NULL,
	"question" text NOT NULL,
	"question_type" varchar NOT NULL,
	"options" jsonb,
	"order_index" integer NOT NULL,
	"is_required" boolean DEFAULT true,
	"category" varchar
);
--> statement-breakpoint
CREATE TABLE "assessment_results" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"assessment_type_id" varchar NOT NULL,
	"answers" jsonb NOT NULL,
	"scores" jsonb,
	"insights" jsonb,
	"recommendations" text,
	"report_url" varchar,
	"completed_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "assessment_types" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"name" varchar NOT NULL,
	"display_name" varchar NOT NULL,
	"description" text,
	"age_min" integer NOT NULL,
	"age_max" integer NOT NULL,
	"duration" integer,
	"is_active" boolean DEFAULT true
);
--> statement-breakpoint
CREATE TABLE "children" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"parent_id" varchar NOT NULL,
	"name" varchar NOT NULL,
	"age" integer NOT NULL,
	"date_of_birth" timestamp,
	"height" integer,
	"weight" integer,
	"profile_color" varchar DEFAULT '#4F46E5',
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "daily_nutrition_tracking" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"date" timestamp NOT NULL,
	"breakfast" jsonb,
	"lunch" jsonb,
	"dinner" jsonb,
	"snacks" jsonb,
	"water_intake" integer,
	"total_calories" integer,
	"total_protein" integer,
	"notes" text,
	"created_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "educational_games" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"title" varchar NOT NULL,
	"description" text,
	"age_min" integer NOT NULL,
	"age_max" integer NOT NULL,
	"category" varchar NOT NULL,
	"difficulty" varchar NOT NULL,
	"game_url" varchar,
	"thumbnail_url" varchar,
	"learning_objectives" jsonb,
	"is_active" boolean DEFAULT true
);
--> statement-breakpoint
CREATE TABLE "game_scores" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"game_id" varchar NOT NULL,
	"score" integer NOT NULL,
	"time_spent" integer,
	"level" integer,
	"played_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "meal_preferences" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"dietary_type" varchar DEFAULT 'vegetarian',
	"allergies" jsonb,
	"disliked_foods" jsonb,
	"favorite_recipes" jsonb,
	"special_notes" text,
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "nutrition_plans" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"week_of" timestamp NOT NULL,
	"meals" jsonb NOT NULL,
	"goals" jsonb,
	"notes" text,
	"created_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "nutritional_goals" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"daily_calories" integer,
	"daily_protein" integer,
	"daily_carbs" integer,
	"daily_fats" integer,
	"daily_fiber" integer,
	"daily_water" integer,
	"vitamins" jsonb,
	"updated_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "progress_photos" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"photo_url" varchar NOT NULL,
	"photo_date" timestamp DEFAULT now(),
	"weight" integer,
	"height" integer,
	"notes" text,
	"created_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "recipes" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"name" varchar NOT NULL,
	"description" text,
	"category" varchar NOT NULL,
	"dietary_type" varchar DEFAULT 'vegetarian' NOT NULL,
	"age_min" integer DEFAULT 5,
	"age_max" integer DEFAULT 16,
	"prep_time" integer,
	"cook_time" integer,
	"servings" integer DEFAULT 1,
	"ingredients" jsonb NOT NULL,
	"instructions" jsonb NOT NULL,
	"nutrition" jsonb NOT NULL,
	"tags" jsonb,
	"image_url" varchar,
	"is_active" boolean DEFAULT true,
	"created_at" timestamp DEFAULT now()
);
--> statement-breakpoint
CREATE TABLE "robotics_modules" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"title" varchar NOT NULL,
	"description" text,
	"age_min" integer NOT NULL,
	"age_max" integer NOT NULL,
	"difficulty" varchar NOT NULL,
	"order_index" integer NOT NULL,
	"content" jsonb,
	"video_url" varchar,
	"project_instructions" text,
	"is_active" boolean DEFAULT true
);
--> statement-breakpoint
CREATE TABLE "robotics_progress" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"module_id" varchar NOT NULL,
	"status" varchar DEFAULT 'not_started' NOT NULL,
	"progress" numeric(5, 2) DEFAULT '0',
	"completed_at" timestamp,
	"notes" text
);
--> statement-breakpoint
CREATE TABLE "sessions" (
	"sid" varchar PRIMARY KEY NOT NULL,
	"sess" jsonb NOT NULL,
	"expire" timestamp NOT NULL
);
--> statement-breakpoint
CREATE TABLE "users" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"email" varchar,
	"first_name" varchar,
	"last_name" varchar,
	"profile_image_url" varchar,
	"stripe_customer_id" varchar,
	"stripe_subscription_id" varchar,
	"subscription_status" varchar DEFAULT 'free',
	"created_at" timestamp DEFAULT now(),
	"updated_at" timestamp DEFAULT now(),
	CONSTRAINT "users_email_unique" UNIQUE("email")
);
--> statement-breakpoint
CREATE TABLE "yoga_pose_sessions" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"pose_id" varchar NOT NULL,
	"duration" integer,
	"completed_at" timestamp DEFAULT now(),
	"notes" text
);
--> statement-breakpoint
CREATE TABLE "yoga_poses" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"name" varchar NOT NULL,
	"sanskrit_name" varchar,
	"description" text,
	"instructions" text,
	"development_category" varchar NOT NULL,
	"benefits" jsonb,
	"age_min" integer DEFAULT 5 NOT NULL,
	"age_max" integer DEFAULT 16 NOT NULL,
	"difficulty" varchar DEFAULT 'beginner' NOT NULL,
	"duration" integer DEFAULT 60,
	"image_url" varchar,
	"video_url" varchar,
	"practice_type" varchar DEFAULT 'pose',
	"practice_description" text,
	"is_active" boolean DEFAULT true
);
--> statement-breakpoint
CREATE TABLE "yoga_programs" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"title" varchar NOT NULL,
	"description" text,
	"age_min" integer NOT NULL,
	"age_max" integer NOT NULL,
	"difficulty" varchar NOT NULL,
	"duration" integer,
	"video_url" varchar,
	"thumbnail_url" varchar,
	"benefits" jsonb,
	"is_active" boolean DEFAULT true
);
--> statement-breakpoint
CREATE TABLE "yoga_sessions" (
	"id" varchar PRIMARY KEY DEFAULT gen_random_uuid() NOT NULL,
	"child_id" varchar NOT NULL,
	"yoga_program_id" varchar NOT NULL,
	"started_at" timestamp DEFAULT now(),
	"completed_at" timestamp,
	"duration" integer,
	"rating" integer,
	"notes" text
);
--> statement-breakpoint
ALTER TABLE "assessment_questions" ADD CONSTRAINT "assessment_questions_assessment_type_id_assessment_types_id_fk" FOREIGN KEY ("assessment_type_id") REFERENCES "public"."assessment_types"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "assessment_results" ADD CONSTRAINT "assessment_results_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "assessment_results" ADD CONSTRAINT "assessment_results_assessment_type_id_assessment_types_id_fk" FOREIGN KEY ("assessment_type_id") REFERENCES "public"."assessment_types"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "children" ADD CONSTRAINT "children_parent_id_users_id_fk" FOREIGN KEY ("parent_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "daily_nutrition_tracking" ADD CONSTRAINT "daily_nutrition_tracking_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "game_scores" ADD CONSTRAINT "game_scores_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "game_scores" ADD CONSTRAINT "game_scores_game_id_educational_games_id_fk" FOREIGN KEY ("game_id") REFERENCES "public"."educational_games"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "meal_preferences" ADD CONSTRAINT "meal_preferences_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "nutrition_plans" ADD CONSTRAINT "nutrition_plans_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "nutritional_goals" ADD CONSTRAINT "nutritional_goals_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "progress_photos" ADD CONSTRAINT "progress_photos_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "robotics_progress" ADD CONSTRAINT "robotics_progress_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "robotics_progress" ADD CONSTRAINT "robotics_progress_module_id_robotics_modules_id_fk" FOREIGN KEY ("module_id") REFERENCES "public"."robotics_modules"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "yoga_pose_sessions" ADD CONSTRAINT "yoga_pose_sessions_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "yoga_pose_sessions" ADD CONSTRAINT "yoga_pose_sessions_pose_id_yoga_poses_id_fk" FOREIGN KEY ("pose_id") REFERENCES "public"."yoga_poses"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "yoga_sessions" ADD CONSTRAINT "yoga_sessions_child_id_children_id_fk" FOREIGN KEY ("child_id") REFERENCES "public"."children"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "yoga_sessions" ADD CONSTRAINT "yoga_sessions_yoga_program_id_yoga_programs_id_fk" FOREIGN KEY ("yoga_program_id") REFERENCES "public"."yoga_programs"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
CREATE INDEX "IDX_session_expire" ON "sessions" USING btree ("expire");