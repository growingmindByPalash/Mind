import { Request, Response } from "express";
import { db } from "../db";
import { userSchema } from "../schema.ts";
import { eq } from "drizzle-orm";
import { hashPassword, comparePassword } from "../utils/hash";
import { generateToken } from "../utils/jwt";

export const register = async (req: Request, res: Response) => {
  const { email, password, role } = req.body;

  const hashed = await hashPassword(password);

  const newUser = await db.insert(users).values({
    email,
    password: hashed,
    role,
  }).returning();

  const token = generateToken(newUser[0]);

  res.json({ token, user: newUser[0] });
};

export const login = async (req: Request, res: Response) => {
  const { email, password } = req.body;

  const user = await db.query.users.findFirst({
    where: eq(users.email, email),
  });

  if (!user) return res.status(400).json({ message: "User not found" });

  const isMatch = await comparePassword(password, user.password);

  if (!isMatch) return res.status(400).json({ message: "Wrong password" });

  const token = generateToken(user);

  res.json({ token, user });
};