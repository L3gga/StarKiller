using Godot;
using System;

public partial class PlayerC : CharacterBody2D
{
	int speed = 300;
	double rotationSpeed  = 1.5;
	RigidBody2D muzzL;
	RigidBody2D muzzR;
	Vector2 muzzPosL;
	Vector2 muzzPosR;
	int frameCount = 1;
	// Called when the node enters the scene tree for the first time.
	public override void _Ready()
	{
		muzzL = GetNode<RigidBody2D>("muzz_l");
		muzzR = GetNode<RigidBody2D>("muzz_r");
		ZIndex = 1;
	}

	// Called every frame. 'delta' is the elapsed time since the previous frame.
	public override void _Process(double delta)
	{
	}

	public void GetInput()
	{
		float inputDirection = Input.GetAxis("ui_up", "ui_down");
		float inputHorizontal = Input.GetAxis("ui_right", "ui_left");
		double rad1 = 90.0 * Math.PI / 180.0;
		double rad2 = 270 * Math.PI / 180.0;	
	} 

	
	public int GetAmmo()
	{
		return frameCount;
	}

	// GETTER FOR MUZZLE POSITION
	// laser needs this position to instantiate infront of the guns
	public Vector2 GetMuzz()
	{
		Vector2 muzzPos = muzzPosL;
		Vector2 zVec = muzzPosL - muzzPosR;
		muzzPos -= zVec / 2;
		return muzzPos;
	}
}
