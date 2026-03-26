package ma.ac.esi.gameverseacademy;

import ma.ac.esi.gameverseacademy.controller.LoginController;
import org.apache.catalina.Context;
import org.apache.catalina.startup.Tomcat;
import java.io.File;
import ma.ac.esi.gameverseacademy.controller.ModController;
import ma.ac.esi.gameverseacademy.controller.ModSubmitController;
import ma.ac.esi.gameverseacademy.controller.LogoutController;

public class Main {

public static void main(String[] args) throws Exception {

Tomcat tomcat = new Tomcat();
tomcat.setPort(6065);
tomcat.getConnector();

String webappDir = new File("src/main/webapp").getAbsolutePath();
Context ctx = tomcat.addWebapp("/gameverseacademy", webappDir);
ctx.setParentClassLoader(Main.class.getClassLoader());

// Enregistrement des servlets
Tomcat.addServlet(ctx, "LoginController", new LoginController()).setLoadOnStartup(1);
ctx.addServletMappingDecoded("/LoginController", "LoginController");
Tomcat.addServlet(ctx, "ModController", new ModController()).setLoadOnStartup(1);
ctx.addServletMappingDecoded("/mods", "ModController");

// Submit Mod
Tomcat.addServlet(ctx, "ModSubmitController", new ModSubmitController()).setLoadOnStartup(1);
ctx.addServletMappingDecoded("/ModSubmitController", "ModSubmitController");

// Logout
Tomcat.addServlet(ctx, "LogoutController", new LogoutController()).setLoadOnStartup(1);
ctx.addServletMappingDecoded("/LogoutController", "LogoutController");

tomcat.start();
System.out.println(">>> http://localhost:6065/gameverseacademy/");

Runtime.getRuntime().addShutdownHook(new Thread(() -> {
try { tomcat.stop(); tomcat.destroy(); }
catch (Exception e) { e.printStackTrace(); }
}));

tomcat.getServer().await();
}
}