using Godot;
using System;
using System.Numerics;
using System.Runtime.CompilerServices;
using System.Security.Cryptography.X509Certificates;

public partial class BackC : Node2D
{
	PackedScene asteroid = GD.Load<PackedScene>("res://asteroid.tscn");
	Godot.Vector2 AstPos;
	int ammo;
	int frameCount = 0;
	Random rng = new Random();
	RichTextLabel AmmoCount;
	CharacterBody2D Player;
	RigidBody2D AstOrg;

	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{

	AmmoCount = GetNode<RichTextLabel>("RichTextLabel");
	Player = GetNode<CharacterBody2D>("Player");
	AstOrg = GetNode<RigidBody2D>("RigidBody2D");

		ZIndex = -1;
		ammo = 1000;
		AstPos = AstOrg.GlobalPosition;
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
		frameCount += 1;
		if (Input.IsActionPressed("ui_FIRE") && Player.GetAmmo() == 1);
		{
			ammo -= 1;
			
		}
		AmmoCount.Text = ammo.ToString();

		if (frameCount == 1)
		{
			RigidBody2D newAst = asteroid.Instantiate<RigidBody2D>();
			newAst.GlobalPosition = AstPos;

			double rand = rng.Next(-100, 100);
			newAst.GlobalPosition.X += rand;
			AddChild(newAst);
			newAst.GravityScale = 0.0F;
		}

		if (frameCount == 180)
		{
			frameCount = 0;
		}else frameCount += 1;
	}
}
