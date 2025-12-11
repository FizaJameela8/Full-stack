package com.dto;

public class User {
	
int id;
String name;
String password;
String dp;
public int getId() {
	return id;
}
public void setId(int id) {
	this.id = id;
}
public String getName() {
	return name;
}
public void setName(String name) {
	this.name = name;
}
public String getPassword() {
	return password;
}
public void setPassword(String password) {
	this.password = password;
}


public String getDp() {
	return dp;
}
public void setDp(String dp) {
	this.dp = dp;
}
@Override
public String toString(){
	return "id: "+id+" name: "+name+" pass: "+password+" dp: "+dp;
}
}
